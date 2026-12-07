import Foundation
import XCTest
@testable import Archway
@testable import ArchwayHelper

final class HelperClientTests: XCTestCase {
    /// XPC calls error handlers on its own queue; a failed request must surface as an error.
    @MainActor
    func testRejectedRequestThrowsInsteadOfCrashing() async {
        let delegate = HelperDelegate(clientRequirement: "identifier \"not.this.app\"")
        let listener = NSXPCListener.anonymous()
        listener.delegate = delegate
        listener.resume()
        defer { listener.invalidate() }
        let client = HelperClient { NSXPCConnection(listenerEndpoint: listener.endpoint) }
        let failed = expectation(description: "Rejected request throws")

        Task {
            do {
                _ = try await client.statuses(paths: [])
                XCTFail("Rejected request returned a result")
            } catch {
                failed.fulfill()
            }
        }
        // A timeout, so a request that never resumes fails the test instead of stalling the suite.
        await fulfillment(of: [failed], timeout: 5)
        withExtendedLifetime(delegate) {}
    }
}
