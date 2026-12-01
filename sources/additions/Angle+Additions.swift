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


    /// Returns an angle with the value of `lhs` multiplied by `rhs`.
    nonisolated
    static func * (lhs: Angle, rhs: Double) -> Angle {
        .radians(lhs.radians * rhs)
    }


    /// Returns an angle with the value of `rhs` multiplied by `lhs`.
    nonisolated
    static func * (lhs: Double, rhs: Angle) -> Angle {
        .radians(lhs * rhs.radians)
    }


    /// Returns the sum of both angles.
    nonisolated
    static func + (lhs: Angle, rhs: Angle) -> Angle {
        .radians(lhs.radians + rhs.radians)
    }


    nonisolated
    var cosSinPoint: CGPoint {
        CGPoint(x: cos(radians), y: sin(radians))
    }

}



