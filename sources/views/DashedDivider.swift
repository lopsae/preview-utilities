//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// A divider line with a dashed line style.
public struct DashedDivider: View {

    let axis: Axis
    let lineWidth: CGFloat

    public init(axis: Axis = .horizontal, lineWidth: CGFloat = 1) {
        self.axis = axis
        self.lineWidth = lineWidth
    }

    @_documentation(visibility: internal)
    public var body: some View {
        AxialLine(
            axis, style: .tertiary,
            strokeStyle: .dividerDash(width: lineWidth, cap: .round)
        )

    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: - Previews


#Preview("Default", traits: .headerFooter, PreviewContent.layout) {
    VStack {
        CaptionedRectangle("Content", color: .cyan, frame: [150, 40])
        DashedDivider()
        CaptionedRectangle("Content", color: .cyan, frame: [150, 40])
        DashedDivider()
        CaptionedRectangle("Content", color: .cyan, frame: [150, 40])
    }
    .floatingCaption("VStack", .colorStyle(.cyan), .alignment(.topLeading))

    HStack {
        CaptionedRectangle("Content\nfixed height", color: .mint, frame: .height(60))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Content", color: .mint, frame: .width(70))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Content", color: .mint)
    }
    .frame(height: 60)
    .floatingCaption("HStack with fixed height", .colorStyle(.cyan), .alignment(.topLeading))

    HStack {
        CaptionedRectangle("Content\nfixed height", color: .mint, frame: .height(60))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Content", color: .red, frame: .width(70))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Content", color: .red)
    }
    .floatingCaption("HStack", .colorStyle(.cyan), .alignment(.topLeading))
}


#Preview("Sizes", traits: .paddingSpacing, .fixedHeaderFooter, PreviewContent.layout) {
    VStack(items: [1, 10, 20]) { lineWidth in
        DashedDivider(lineWidth: lineWidth)
        .floatingCaption(.height, .colorStyle(.brown))
    }

    DashedDivider()

    // TODO: Could use vertical floatingCaption when implemented.
    HStack([(1, FloatingAlignment.top), (10, .center), (20, .bottom)], id: \.0, spacing: 32) { lineWidth, alignment in
        DashedDivider(axis: .vertical, lineWidth: lineWidth)
        .floatingCaption(.width, .colorStyle(.brown), .alignment(alignment))
    }

    DashedDivider()

    VStack(items: [1, 2, 4, 6, 10, 16]) { lineWidth in
        DashedDivider(lineWidth: lineWidth)
    }

    VisibleSpacer()
}


#Preview("HStack Height", traits: .fixedHeader, PreviewContent.layout) {
    PreviewCaption("""
        Note that in certain cases where a stack is space constrained, content that expands (like 
        a `DashedDivider`) will use the space that is available to the stack, **NOT** stack final 
        size, which could be larger due to other views in the stack.
        """)
    .paragraph("""
        In those cases, the Stack may need a fixed size to allow views like `DashedDivider` to show
        properly.
        """)

    CaptionedRectangle("Fixed Height", color: .brown, frame: [150, 20])

    HStack {
        CaptionedRectangle("Fixed height\nContent", color: .mint, frame: .height(40))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Expanding\nContent", color: .mint, frame: .width(70))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Expanding\nContent", color: .mint)
    }
    .frame(height: 60)
    .floatingCaption("HStack with fixed height", .colorStyle(.cyan), .alignment(.outerTopLeading))

    HStack {
        CaptionedRectangle("Fixed height\nContent", color: .mint, frame: .height(60))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Squished\nContent!", color: .red, frame: .width(70))
        DashedDivider(axis: .vertical)
        CaptionedRectangle("Squished\nContent!", color: .red)
    }
    .floatingCaption("HStack", .colorStyle(.cyan), .alignment(.outerBottomLeading))
}


#Preview("Space Distribution", traits: .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var fixedHeight: Double = 200

    PreviewCaption("""
        Seems `HStack` (and likely also `VStack`) will resize an internal view that is trying to
        expand with the size the `HStack` is allowed to have, even if content
        inside is making it larger.
        """)

    Slider.captioned(
        "Fixed Height",
        value: $fixedHeight, in: 0...500,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger)

    VStack {
        VStack {
            CaptionedRectangle("Fixed Height", color: .brown, frame: [150, fixedHeight])

            HStack {
                CaptionedRectangle("Fixed Size", color: .mint, frame: [100, 100])
                DashedDivider(axis: .vertical)
                CaptionedRectangle("Squished\nMax Height", color: .red, frame: .width(100))
            }
            .floatingCaption("HStack", .colorStyle(.cyan), .alignment(.topLeading))
        }
        .floatingCaption("VStack", .colorStyle(.orange), .alignment(.bottom))

        VisibleSpacer()
    }
    .floatingCaption("VStack", .colorStyle(.gray), .alignment(.bottomTrailing))
}
