//
//  SettingsTests.swift
//  IP ConnectTests
//

import Foundation
import Testing
@testable import IP_Connect

/// Tests the persisted settings model only; the `Settings` class itself
/// reads and writes the app's real configuration file.
struct SettingsTests {

    typealias Model = IP_Connect.Settings.Settings

    @Test func defaultsAreAllOff() {
        let model = Model()
        #expect(model.showLocation == false)
        #expect(model.showExternalIP == false)
        #expect(model.useNotifications == false)
        #expect(model.useColorIcons == false)
    }

    @Test func roundTripsThroughJSON() throws {
        var model = Model()
        model.showLocation = true
        model.useNotifications = true

        let data = try JSONEncoder().encode(model)
        let decoded = try JSONDecoder().decode(Model.self, from: data)

        #expect(decoded.showLocation)
        #expect(decoded.showExternalIP == false)
        #expect(decoded.useNotifications)
        #expect(decoded.useColorIcons == false)
    }

    @Test func decodesExistingConfigurationFormat() throws {
        let json = #"{"showLocation":false,"showExternalIP":true,"useNotifications":false,"useColorIcons":true}"#

        let decoded = try JSONDecoder().decode(Model.self, from: Data(json.utf8))

        #expect(decoded.showExternalIP)
        #expect(decoded.useColorIcons)
        #expect(decoded.showLocation == false)
        #expect(decoded.useNotifications == false)
    }
}
