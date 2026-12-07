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

    // FIXME: Simulator device name is unstable, can be "Clone 1 of ...". Print it, but do not use it for tests.

    /// Description of the device and OS running the current process.
    public static var description: String {
        let environment = ProcessInfo.processInfo.environment
        // Set by the simulator; nil when running on a real device or on macOS.
        let simulatorName = environment["SIMULATOR_DEVICE_NAME"]        // E.g. "iPhone 18 Pro".
        let simulatorModel = environment["SIMULATOR_MODEL_IDENTIFIER"]  // E.g. "iPhone19,2".
        let simulatorRuntime = environment["SIMULATOR_RUNTIME_VERSION"] // E.g. "27.0".

        #if canImport(UIKit)
        let os = "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)" //  E.g. "iOS 27.0".
        #else
        let os = "macOS \(ProcessInfo.processInfo.operatingSystemVersionString)"
        #endif

        return """
            OS: \(os)
            Simulator: \(simulatorName ?? "none") \
            (\(simulatorModel ?? "Unknown model"), runtime \(simulatorRuntime ?? "Unknown runtime"))
            """
    }

}
