import Testing
@testable import UniFiBar

@MainActor
@Suite("WiFiStatus roam state reset")
struct WiFiStatusTests {

    @Test("markDisconnected clears recentlyRoamed")
    func markDisconnectedClearsRecentlyRoamed() {
        let status = WiFiStatus()
        status.recentlyRoamed = true
        status.markDisconnected()
        #expect(status.recentlyRoamed == false)
    }

    @Test("markDisconnected clears roamedFrom")
    func markDisconnectedClearsRoamedFrom() {
        let status = WiFiStatus()
        status.roamedFrom = "AP-Old"
        status.markDisconnected()
        #expect(status.roamedFrom == nil)
    }

    @Test("markError clears recentlyRoamed")
    func markErrorClearsRecentlyRoamed() {
        let status = WiFiStatus()
        status.recentlyRoamed = true
        status.markError(.invalidAPIKey)
        #expect(status.recentlyRoamed == false)
    }

    @Test("markError clears roamedFrom")
    func markErrorClearsRoamedFrom() {
        let status = WiFiStatus()
        status.roamedFrom = "AP-Old"
        status.markError(.invalidAPIKey)
        #expect(status.roamedFrom == nil)
    }
}
