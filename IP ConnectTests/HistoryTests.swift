//
//  HistoryTests.swift
//  IP ConnectTests
//

import Foundation
import Testing
@testable import IP_Connect

/// Exercises the file-append helpers against a temporary file so the
/// user's real `ip_history.txt` is never touched.
struct HistoryTests {

    let fileURL: URL

    init() throws {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        fileURL = directory.appendingPathComponent("ip_history.txt")
    }

    private func contents() throws -> String {
        try String(contentsOf: fileURL, encoding: .utf8)
    }

    @Test func newFileStartsWithHeader() throws {
        try "203.0.113.7, None".appendLineToURL(fileURL: fileURL)

        #expect(try contents() == "Current IP, Prior IP, Date\n203.0.113.7, None\n")
    }

    @Test func existingFileIsAppendedWithoutRepeatingHeader() throws {
        try "203.0.113.7, None".appendLineToURL(fileURL: fileURL)
        try "198.51.100.23, 203.0.113.7".appendLineToURL(fileURL: fileURL)

        let lines = try contents().split(separator: "\n")
        #expect(lines == [
            "Current IP, Prior IP, Date",
            "203.0.113.7, None",
            "198.51.100.23, 203.0.113.7",
        ])
    }

    @Test func appendToURLDoesNotAddNewline() throws {
        try "first".appendToURL(fileURL: fileURL)
        try "second".appendToURL(fileURL: fileURL)

        #expect(try contents() == "Current IP, Prior IP, Date\nfirstsecond")
    }
}
