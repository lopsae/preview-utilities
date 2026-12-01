//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


extension Angle {

    nonisolated var turn: Double {
        radians / .tau
    }

    /// Creates an angle with the given turn value.
    nonisolated
    static func turn(_ turn: Double) -> Self {
        .radians(turn * .tau)
    }


    nonisolated
    var cosSinPoint: CGPoint {
        CGPoint(x: cos(radians), y: sin(radians))
    }

}



