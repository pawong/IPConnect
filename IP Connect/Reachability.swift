//
//  Reachability.swift
//  IP Connect
//
//  Created by Paul Wong on 4/2/18.
//  Copyright © 2018-2027 Mazookie, LLC. All rights reserved.
//

import Foundation
import Network

extension Notification.Name {
    public static let reachabilityChanged = Notification.Name("reachabilityChanged")
}

/// Monitors network connectivity using `NWPathMonitor` and posts `.reachabilityChanged`
/// on the main queue whenever the connection type changes.
public class Reachability {

    public enum Connection: CustomStringConvertible {
        case none, wifi, cellular

        public var description: String {
            switch self {
            case .cellular: return "Cellular"
            case .wifi: return "WiFi"
            case .none: return "No Connection"
            }
        }
    }

    /// Set to `false` to report `.none` when the only route is cellular (default `true`).
    public var allowsCellularConnection: Bool = true

    /// The notification center on which "reachability changed" events are posted.
    public var notificationCenter: NotificationCenter = NotificationCenter.default

    /// The most recent connection state. Updated on the main queue.
    public private(set) var connection: Connection = .none

    private var monitor: NWPathMonitor?
    private var hasReceivedInitialPath = false
    private let monitorQueue = DispatchQueue(label: "mazookie.reachability")

    public init() {}

    /// Kept for source compatibility. `NWPathMonitor` watches the system's overall
    /// network path rather than a specific host, so the hostname is not used.
    public convenience init?(hostname: String) {
        self.init()
    }

    deinit {
        monitor?.cancel()
    }
}

public extension Reachability {

    // MARK: - Notifier methods

    func startNotifier() throws {
        guard monitor == nil else { return }

        // A cancelled NWPathMonitor can't be restarted, so create a new one each time.
        let monitor = NWPathMonitor()
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                self?.update(with: path)
            }
        }
        monitor.start(queue: monitorQueue)
        self.monitor = monitor
    }

    func stopNotifier() {
        monitor?.cancel()
        monitor = nil
        hasReceivedInitialPath = false
    }
}

private extension Reachability {

    /// Maps a network path to a `Connection`. Any non-cellular route (Wi-Fi, Ethernet, etc.)
    /// is reported as `.wifi`, matching the previous SystemConfiguration-based behavior.
    func connection(for path: NWPath) -> Connection {
        guard path.status == .satisfied else { return .none }
        if path.usesInterfaceType(.cellular) && !path.usesInterfaceType(.wifi) && !path.usesInterfaceType(.wiredEthernet) {
            return allowsCellularConnection ? .cellular : .none
        }
        return .wifi
    }

    /// Called on the main queue. Posts a notification for the first path and for every change.
    func update(with path: NWPath) {
        let newConnection = connection(for: path)
        guard !hasReceivedInitialPath || newConnection != connection else { return }

        hasReceivedInitialPath = true
        connection = newConnection
        notificationCenter.post(name: .reachabilityChanged, object: self)
    }
}
