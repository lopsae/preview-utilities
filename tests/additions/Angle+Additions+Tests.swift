//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@testable import PreviewUtilities

import SwiftUI
import Testing


struct AngleAdditionsTests {

    @Test func assumptions() {
        let angle: Angle = .radians(2)

        #expect(angle * 2 == .radians(4))
        #expect(angle / 2 == .radians(1))

        #expect(angle + .radians(1) == .radians(3))
        #expect(angle - .radians(1) == .radians(1))

        // Angles are not normalized.
        #expect(Angle.radians(.pi * 2) != Angle.radians(.zero))
        #expect(Angle.radians(.pi * 3) != Angle.radians(.pi))
    }


    @Test func turns() {
        #expect(Angle.turn(0) == Angle.radians(0))
        #expect(Angle.turn(1) == Angle.radians(.tau))

        #expect(Angle.turn(1/4) == Angle.radians(.tau / 4))
        #expect(Angle.turn(1/3) == Angle.radians(.tau / 3))
        #expect(Angle.turn(-1/4) == Angle.radians(-.tau / 4))

        #expect(Angle.radians(.tau).turn == 1)
        #expect(Angle.radians(.tau/4).turn == 1.0/4.0)
        #expect(Angle.radians(.tau/3).turn == 1.0/3.0)
        #expect(Angle.radians(-.tau/4).turn == -1.0/4.0)


        // Angles are not normalized.
        #expect(Angle.turn(2) != Angle.radians(.tau))
        #expect(Angle.turn(-1/4) != Angle.radians(.tau * 3 / 4))
    }

}
