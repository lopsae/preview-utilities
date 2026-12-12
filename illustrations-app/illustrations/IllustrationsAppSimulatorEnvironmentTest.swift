//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities

import OSLog
import Testing


@MainActor
struct IllustrationsAppSimulatorEnvironmentTest {

    let logger: Logger = .init()

    /// Illustrations-App tests are expected to run in a specific simulator and operating system.
    ///
    /// Visual elements like fonts and spacing may differ in different environments.
    @Test func simulatorEnvironment() {
        logger.info("Simulator Name: \(SimulatorEnvironment.name)")
        let expected = """
            OS: iOS 27.0
            Model: iPhone19,2
            Runtime: 27.0
            """
        #expect(SimulatorEnvironment.description == expected)
    }

}
