import Foundation

public final class PulseKit {

    private static let manager = PulseManager()

    private init() {}

    public static func start() {
        Task {
            await manager.start()
        }
    }

    public static func trackScreen(_ name: String) {
        Task {
            await manager.trackScreen(name)
        }
    }

    public static func enableLogging(_ enabled: Bool) {
        Task {
            await manager.enableLogging(enabled)
        }
    }
}
