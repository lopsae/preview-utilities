//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@testable import PreviewUtilities

import Testing


struct FloatingAlignmentTests {

    // Couple of rotations mentioned in documentation examples.
    @Test func rotationDocumentationExamples() {
        let innerTop     = FloatingAlignment.InnerAlignment.topCenter
        let innerLeading = FloatingAlignment.InnerAlignment.leadingCenter
        #expect(innerTop.rotated(to: .downward) == innerLeading)

        let outerTopLeading    = FloatingAlignment.OuterAlignment.topLeading
        let outerLeadingBottom = FloatingAlignment.OuterAlignment.leadingBottom
        #expect(outerTopLeading.rotated(to: .downward) == outerLeadingBottom)
    }

}
