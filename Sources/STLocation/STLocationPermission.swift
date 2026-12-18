//
//  STLocationPermission.swift
//  STLocation
//

import CoreLocation
import STBaseProject

/// 定位权限适配器，复用 `STLocationManager` 的授权实现。
@MainActor
public final class STLocationPermission: STPermission {

    public enum Scope {
        case whenInUse
        case always
    }

    public let scope: Scope

    private let manager: STLocationManager

    public init(scope: Scope = .whenInUse) {
        self.scope = scope
        self.manager = .shared
    }

    public var kind: STPermissionKind {
        switch scope {
        case .whenInUse: return .locationWhenInUse
        case .always:    return .locationAlways
        }
    }

    public var requiredInfoPlistKeys: [String] {
        switch scope {
        case .whenInUse:
            return ["NSLocationWhenInUseUsageDescription"]
        case .always:
            return ["NSLocationAlwaysAndWhenInUseUsageDescription"]
        }
    }

    public func status() async -> STPermissionStatus {
        await withCheckedContinuation { continuation in
            manager.st_checkLocationPermission { status in
                continuation.resume(returning: Self.map(status))
            }
        }
    }

    public func request() async -> STPermissionStatus {
        let current = await status()
        guard current == .notDetermined else { return current }

        return await withCheckedContinuation { continuation in
            switch scope {
            case .whenInUse:
                manager.st_requestWhenInUseAuthorization { status in
                    continuation.resume(returning: Self.map(status))
                }
            case .always:
                manager.st_requestAlwaysAuthorization { status in
                    continuation.resume(returning: Self.map(status))
                }
            }
        }
    }

    public nonisolated static func map(_ status: CLAuthorizationStatus) -> STPermissionStatus {
        switch status {
        case .authorizedWhenInUse, .authorizedAlways: return .authorized
        case .notDetermined: return .notDetermined
        case .denied:        return .denied
        case .restricted:    return .restricted
        @unknown default:    return .denied
        }
    }
}
