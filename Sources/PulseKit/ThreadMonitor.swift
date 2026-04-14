//
//  ThreadMonitor.swift
//  PulseKit
//
//  Created by Sathish Kumar RS on 14/04/26.
//

import Foundation

import Foundation

import Foundation

final class ThreadMonitor {

    private var task: Task<Void, Never>?

    // Configuration
    private let threshold: Double = 0.2            // 200ms freeze detection
    private let interval: UInt64 = 200_000_000     // 0.2 sec (nanoseconds)

    func startMonitoring() {
        print("ThreadMonitor started")

        task = Task { [threshold, interval] in

            let monitorStart = Date()
            var lastReportedTime: CFAbsoluteTime = 0   // local state (no self)

            while !Task.isCancelled {

                // Ignore first 2 seconds (startup noise)
                if Date().timeIntervalSince(monitorStart) < 2 {
                    try? await Task.sleep(nanoseconds: interval)
                    continue
                }

                let start = CFAbsoluteTimeGetCurrent()

                // Measure main thread delay
                let delay = await MainActor.run { () -> CFAbsoluteTime in
                    return CFAbsoluteTimeGetCurrent() - start
                }

                // Check threshold
                if delay > threshold {
                    let now = CFAbsoluteTimeGetCurrent()

                    // Throttle logs (1 per second)
                    if now - lastReportedTime > 1.0 {
                        print("[PulseKit] ⚠️ Main thread blocked: \(delay)s")
                        lastReportedTime = now
                    }
                }

                try? await Task.sleep(nanoseconds: interval)
            }
        }
    }

    func stopMonitoring() {
        task?.cancel()
        task = nil
    }
}
