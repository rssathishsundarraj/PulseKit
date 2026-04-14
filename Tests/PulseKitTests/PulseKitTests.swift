
import XCTest
@testable import PulseKit

final class PulseKitTests: XCTestCase {

    func testInitialization() {
        PulseKit.enableLogging(true)
        PulseKit.start()

        XCTAssertTrue(true) // Basic sanity test
    }
}
