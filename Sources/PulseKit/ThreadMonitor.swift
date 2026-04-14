//
//  ThreadMonitor.swift
//  PulseKit
//
//  Created by Sathish Kumar RS on 14/04/26.
//

import Foundation

final class ThreadMonitor {

    private var timer: DispatchSourceTimer?
    private var startTime = Date()

    func startMonitoring() {
        let queue = DispatchQueue(label: "pulse.thread.monitor")

        timer = DispatchSource.makeTimerSource(queue: queue)
        timer?.schedule(deadline: .now(), repeating: 0.2)

        timer?.setEventHandler { [weak self] in
            guard let self = self else { return }

            // ⛔ Ignore first 2 seconds (app startup noise)
            guard Date().timeIntervalSince(self.startTime) > 2 else { return }

            let start = CFAbsoluteTimeGetCurrent()

            DispatchQueue.main.async {
                let delay = CFAbsoluteTimeGetCurrent() - start

                if delay > 0.2 { // relaxed threshold
                    print("[PulseKit] ⚠️ Main thread blocked: \(delay)s")
                }
            }
        }

        timer?.resume()
    }
}
