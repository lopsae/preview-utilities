//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import Foundation
#if canImport(UIKit)
import UIKit
#endif


@MainActor
public enum SimulatorEnvironment {

    /// Description of the device and OS running the current process.
    public static var description: String {
        let environment = ProcessInfo.processInfo.environment
        let simulatorModel = environment["SIMULATOR_MODEL_IDENTIFIER"]  // E.g. "iPhone19,2".
        let simulatorRuntime = environment["SIMULATOR_RUNTIME_VERSION"] // E.g. "27.0".

        #if canImport(UIKit)
        let os = "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)" //  E.g. "iOS 27.0".
        #else
        let os = "macOS \(ProcessInfo.processInfo.operatingSystemVersionString)"
        #endif

        return """
            OS: \(os)
            Model: \(simulatorModel ?? "Unknown model")
            Runtime: \(simulatorRuntime ?? "Unknown runtime")
            """
    }

    /// Name of the simulator.
    ///
    /// Returns `"Unknown"` when running on a device or macOS.
    public static var name: String {
        let environment = ProcessInfo.processInfo.environment
        // Set by the simulator; nil when running on a real device or on macOS.
        // E.g. "iPhone 18 Pro", or "Clone 1 of iPhone 18 Pro".
        let simulatorName = environment["SIMULATOR_DEVICE_NAME"]
        return simulatorName ?? "Unknown"
    }

}
