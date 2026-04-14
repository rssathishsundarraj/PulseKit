//
//  LaunchTracker.swift
//  PulseKit
//
//  Created by Sathish Kumar RS on 14/04/26.
//

import Foundation

final class LaunchTracker {

    private let processStart = ProcessInfo.processInfo.systemUptime

    func trackLaunch() {
        let start = processStart

        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            let now = ProcessInfo.processInfo.systemUptime
            let launchTime = now - start

            print("[PulseKit] App Launch Time: \(launchTime) seconds")
        }
    }
}
