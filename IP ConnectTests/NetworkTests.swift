//
//  NetworkTests.swift
//  IP ConnectTests
//

import Testing
@testable import IP_Connect

@MainActor
struct NetworkTests {

    // MARK: - parseIP

    @Test("Extracts an IPv4 address from a server response", arguments: [
        ("203.0.113.7", "203.0.113.7"),
        ("203.0.113.7\n", "203.0.113.7"),
        ("Your IP is 198.51.100.23 today", "198.51.100.23"),
        ("<html><body>192.0.2.1</body></html>", "192.0.2.1"),
    ])
    func parseIPExtractsAddress(message: String, expected: String) {
        #expect(Network().parseIP(message) == expected)
    }

    @Test("Returns an empty string when there is no IPv4 address", arguments: [
        "",
        "N/A",
        "Service unavailable",
        "2001:db8::1",
        "10.0.1",
    ])
    func parseIPReturnsEmptyWithoutAddress(message: String) {
        #expect(Network().parseIP(message).isEmpty)
    }

    @Test("Accepts the edges of the valid octet range", arguments: [
        "0.0.0.0",
        "255.255.255.255",
        "199.249.200.250",
    ])
    func parseIPAcceptsBoundaryOctets(address: String) {
        #expect(Network().parseIP(address) == address)
    }

    @Test("Rejects octets outside 0-255 or with leading zeros", arguments: [
        "999.999.999.999",
        "256.1.2.3",
        "1.2.3.256",
        "300.20.10.5",
        "01.2.3.4",
        "1.2.3.004",
    ])
    func parseIPRejectsInvalidOctets(message: String) {
        #expect(Network().parseIP(message).isEmpty)
    }

    @Test func parseIPSkipsInvalidAddressAndFindsValidOne() {
        #expect(Network().parseIP("bad 999.1.2.3 good 203.0.113.7") == "203.0.113.7")
    }

    @Test func parseIPReturnsFirstAddressWhenSeveralArePresent() {
        #expect(Network().parseIP("203.0.113.7, 198.51.100.23") == "203.0.113.7")
    }

    // MARK: - updatePublicIP

    @Test func updatePublicIPIgnoresResponsesWithoutAnAddress() {
        let network = Network()
        network.setHasIpChanged(false)

        network.updatePublicIP("Service unavailable")

        #expect(network.externalIP == "N/A")
        #expect(network.priorIP == "None")
        #expect(network.getHasIpChanged() == false)
    }

    @Test func updatePublicIPIgnoresAnUnchangedAddress() {
        let network = Network()
        network.externalIP = "203.0.113.7"
        network.priorIP = "203.0.113.7"
        network.setHasIpChanged(false)

        network.updatePublicIP("203.0.113.7")

        #expect(network.externalIP == "203.0.113.7")
        #expect(network.getHasIpChanged() == false)
    }

    // MARK: - hasIpChanged

    @Test func hasIpChangedStartsTrueAndCanBeCleared() {
        let network = Network()
        #expect(network.getHasIpChanged())

        network.setHasIpChanged(false)
        #expect(network.getHasIpChanged() == false)
    }

    // MARK: - getIFAddresses

    @Test func interfaceAddressesExcludeIPv6WhenNotRequested() throws {
        for interface in Network().getIFAddresses(false) {
            let address = try #require(interface["ip_address"])
            #expect(!address.contains(":"), "Unexpected IPv6 address \(address)")
        }
    }

    @Test func interfaceAddressesHaveNameAndSkipLoopback() throws {
        for interface in Network().getIFAddresses(true) {
            let name = try #require(interface["name"])
            #expect(!name.isEmpty)
            #expect(name != "lo0")
            #expect(interface["ip_address"] != "127.0.0.1")
        }
    }
}
