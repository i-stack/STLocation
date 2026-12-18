import CoreLocation
import Testing
import STBaseProject
@testable import STLocation

@Suite struct STLocationPermissionTests {

    @MainActor
    @Test func whenInUseKindAndKeys() {
        let permission = STLocationPermission(scope: .whenInUse)
        #expect(permission.kind == .locationWhenInUse)
        #expect(permission.requiredInfoPlistKeys == ["NSLocationWhenInUseUsageDescription"])
    }

    @MainActor
    @Test func alwaysKindAndKeys() {
        let permission = STLocationPermission(scope: .always)
        #expect(permission.kind == .locationAlways)
        #expect(permission.requiredInfoPlistKeys == ["NSLocationAlwaysAndWhenInUseUsageDescription"])
    }

    @Test func statusMapping() {
        #expect(STLocationPermission.map(.notDetermined) == .notDetermined)
        #expect(STLocationPermission.map(.authorizedWhenInUse) == .authorized)
        #expect(STLocationPermission.map(.authorizedAlways) == .authorized)
        #expect(STLocationPermission.map(.denied) == .denied)
        #expect(STLocationPermission.map(.restricted) == .restricted)
    }
}
