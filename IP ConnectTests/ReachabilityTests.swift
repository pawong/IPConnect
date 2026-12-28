//
//  ReachabilityTests.swift
//  IP ConnectTests
//

import Testing
@testable import IP_Connect

struct ReachabilityTests {

    @Test("Connection descriptions match the menu and log text", arguments: [
        (Reachability.Connection.none, "No Connection"),
        (.wifi, "WiFi"),
        (.cellular, "Cellular"),
    ])
    func connectionDescription(connection: Reachability.Connection, expected: String) {
        #expect(connection.description == expected)
    }

    @Test func newInstanceReportsNoConnectionUntilStarted() {
        let reachability = Reachability()
        #expect(reachability.connection == .none)
        #expect(reachability.allowsCellularConnection)
    }

    @Test func hostnameInitializerStillSucceeds() {
        #expect(Reachability(hostname: "8.8.8.4") != nil)
    }

    @Test func stopWithoutStartIsSafe() {
        let reachability = Reachability()
        reachability.stopNotifier()
        #expect(reachability.connection == .none)
    }
}
