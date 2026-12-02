//
//  TestingSimulatorEnvironmentTest.swift
//  PreviewUtilities
//
//  Created by Maic Lopez Saenz on 2026-12-01.
//


import PreviewUtilities

import Testing


struct IllustrationsSimulatorEnvironmentTest {

    /// Illustrations are expected to run in a specific simulator and operating system.
    ///
    /// Visual elements like fonts and spacing may differ in different environments.
    @Test func simulatorEnvironment() {
        let expected = """
            OS: iOS 27.0
            Simulator: iPhone 18 Pro (iPhone19,2, runtime 27.0)
            """
        #expect(SimulatorEnvironment.description == expected)
    }

}
