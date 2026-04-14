//
//  PulseManager.swift
//  PulseKit
//
//  Created by Sathish Kumar RS on 14/04/26.
//

import Foundation

actor PulseManager {

    private let launchTracker = LaunchTracker()
    private let memoryTracker = MemoryTracker()
    private let threadMonitor = ThreadMonitor()

    private var isLoggingEnabled = false

    func start() {
        launchTracker.trackLaunch()
        memoryTracker.startMonitoring()
        threadMonitor.startMonitoring()

        log("PulseKit started")
    }

    func trackScreen(_ name: String) {
        log("Screen tracked: \(name)")
    }

    func enableLogging(_ enabled: Bool) {
        isLoggingEnabled = enabled
    }

    private func log(_ message: String) {
        guard isLoggingEnabled else { return }
        print("[PulseKit] \(message)")
    }
}
