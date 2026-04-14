//
//  LaunchTracker.swift
//  PulseKit
//
//  Created by Sathish Kumar RS on 14/04/26.
//

import Foundation

final class LaunchTracker {

    private var startTime: CFAbsoluteTime = CFAbsoluteTimeGetCurrent()

    func trackLaunch() {
        let endTime = CFAbsoluteTimeGetCurrent()
        let launchTime = endTime - startTime

        print("[PulseKit] App Launch Time: \(launchTime) seconds")
    }
}
