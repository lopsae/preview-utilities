//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities

import Testing


struct LayoutRotationTests {

    @Test func nextPrevious() {
        let ordered: [LayoutRotation] = [.identity, .downward, .inverse, .upward]
        for (index, rotation) in ordered.indexed() {
            let next = ordered[wrapping: index + 1]
            #expect(rotation.next == next)

            let previous = ordered[wrapping: index - 1]
            #expect(rotation.previous == previous)
        }
    }

}
