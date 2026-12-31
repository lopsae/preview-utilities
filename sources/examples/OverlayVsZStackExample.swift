//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import GeometryAdditions
import SwiftUI


// MARK: - Previews


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: Eg: Overlay
#Preview("Eg: Overlay", traits: .headerFooter, PreviewContent.layout) {
    PreviewCaption("""
        `overlay` allows its content to overflow around the owner view, without modifying the owner
        position or size and providing alignment options.
        """)

    CaptionedRectangle("Parent Content", color: .blue, frame: .square(of: 200), traits: .displaySize)
    .overlay(alignment: .bottomTrailing) {
        Text("Lorem ipsum dolor sit amet,\nconsectetur adipiscing elit.")
        .font(.title3)
        .fixedSize()
        .floatingCaption(
            "`overlay` content", alignment: .outerTopTrailing,
            traits: .style(.brown)
        )
    }
    .debugGeometry(.caption("overlay"), .size, .alignment(.outerBottomTrailing))
}


// MARK: Eg: ZStack
#Preview("Eg: ZStack", traits: .headerFooter, PreviewContent.layout) {
    PreviewCaption("""
        `ZStack` of the same elements, which grows to accomodate the size of all contained elements.
        """)

    ZStack(alignment: .bottomTrailing) {
        CaptionedRectangle("Parent Content", color: .blue, frame: .square(of: 200), traits: .displaySize)
        Text("Lorem ipsum dolor sit amet,\nconsectetur adipiscing elit.")
        .font(.title3)
        .fixedSize()
        .floatingCaption(
            "`overlay` content", alignment: .outerTopTrailing,
            traits: .style(.brown)
        )
    }
    .debugGeometry(.caption("ZStack"), .size, .alignment(.outerBottomTrailing))
}


// MARK: Overlay+GeometryReader alignment
#Preview("Overlay+GeometryReader alignment", traits: .fixedHeaderFooter) {
    PreviewCaption("""
        `GeometryReader` takes the size of its container, even if the content is bigger. Bigger
        content is always aligned `topLeading` with no possible way to modify it through
        `GeometryReader` alone.
        """)

    VisibleSpacer()

    CaptionedRectangle("Parent Content", color: .blue, frame: .square(of: 150), traits: .displaySize)
    .overlay(alignment: .bottomTrailing) {
        // Geometry reader will remain the size of its container, even if content is bigger.
        // And the content inside will always be topLeading aligned, with no way to configure.
        GeometryReader { geometry in
            ClearRectangle(size: geometry.size.multiplying(by: 1.5), fill: .orange.quinary)
            .floatingCaption(
                "Large content\nin `GeometryReader`", alignment: .outerBottomTrailing,
                traits: .style(.orange), .size
            )
        } // GeometryReader
        .floatingCaption(
            "`GeometryReader`", alignment: .outerTopTrailing,
            traits: .style(.brown), .size
        )
    }
    .debugGeometry(.caption("overlay"), .size, .alignment(.outerBottomTrailing))

    VisibleSpacer()
}


// MARK: GeometryReader+Frame alignment
#Preview("GeometryReader+Frame alignment", traits: .fixedHeaderFooter) {
    PreviewCaption("""
        `GeometryReader` takes the size of its container, even if the content is bigger. Using a
        to wrap the `GeometryReader` content can provide alignment support.
        """)

    VisibleSpacer()

    CaptionedRectangle("Parent Content", color: .blue, frame: .square(of: 150), traits: .displaySize)
    // The overlay alignment is irrelevant, since the content will always take the available space.
    .overlay(alignment: .bottom) {
        GeometryReader { geometry in
            ClearRectangle(size: geometry.size.multiplying(by: 1.5), fill: .orange.quinary)
            .floatingCaption(
                "Large content\nin `GeometryReader`", alignment: .outerBottomTrailing,
                traits: .style(.orange), .size
            )
            .frame(size: geometry.size, alignment: .top)

        } // GeometryReader
        .floatingCaption(
            "`GeometryReader`", alignment: .outerTopTrailing,
            traits: .style(.brown), .size
        )
    }
    .debugGeometry(.caption("overlay"), .size, .alignment(.outerBottomTrailing))

    VisibleSpacer()
}
