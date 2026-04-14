//
//  MemoryTracker.swift
//  PulseKit
//
//  Created by Sathish Kumar RS on 14/04/26.
//

import Foundation
import MachO

final class MemoryTracker {

    private var timer: Timer?

    func startMonitoring() {
        timer = Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true) { _ in
            self.logMemoryUsage()
        }
    }

    private func logMemoryUsage() {
        let usedMB = self.memoryUsage()
        print("[PulseKit] Memory Usage: \(usedMB) MB")
    }

    private func memoryUsage() -> Double {
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout.size(ofValue: info)) / 4

        let kerr: kern_return_t = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: 1) {
                task_info(mach_task_self_,
                          task_flavor_t(MACH_TASK_BASIC_INFO),
                          $0,
                          &count)
            }
        }

        if kerr == KERN_SUCCESS {
            return Double(info.resident_size) / 1048576.0
        } else {
            return 0
        }
    }
}
