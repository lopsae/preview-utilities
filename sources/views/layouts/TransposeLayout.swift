//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI

// FUTURE: Can the layout expose the firstBaseLine and lastBaseline alignments through custom
// horizontal alignment properties?


/// A custom layout that transposes the width and height of its subviews.
///
/// This layout swaps the width and height in both the size proposal sent to the subviews and the
/// resulting size reported to the container view. This enables the geometry of the rotated view to
/// participate with the layout system.
///
/// This layout does not modify how the views are presented. Apply the `.rotationEffect` modifier to
/// visually rotate the views.
///
/// The subviews are arranged in the same manner as a centered `ZStack`.
nonisolated
struct TransposeLayout: Layout {

    // FIXME: change to isTransposed and default to true.
    let orientation: TransposeOrientation

    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let transposedProposal = orientation.isTransposed ? proposal.transposed : proposal
        let size = subviews.envelopingSize(for: transposedProposal)
        return orientation.isTransposed ? size.transposed : size
    }


    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        let transposedSize = orientation.isTransposed ? bounds.size.transposed : bounds.size
        let transposedProposal = ProposedViewSize(transposedSize)
        subviews.placeAll(at: bounds.centerPoint, anchor: .center, proposal: transposedProposal)
    }

}


// MARK: - View Extension


extension View {

    /// Transposes the view interaction with the layout, and applies a rotation effect.
    func transposeLayout(_ orientation: TransposeOrientation) -> some View {
        TransposeLayout(orientation: orientation) { self }
            .rotationEffect(orientation.rotationAngle, anchor: .center)
    }

}


nonisolated
enum TransposeOrientation: CaseIterable {
    case normal
    case downward
    case inverse
    case upward

    var rotationAngle: Angle {
        switch self {
        case .normal:   .zero
        case .downward: .turn(1/4)
        case .inverse:  .turn(-1/2)
        case .upward:   .turn(-1/4)
        }
    }

    var isTransposed: Bool {
        switch self {
        case .normal, .inverse:  false
        case .upward, .downward: true
        }
    }

    var displayName: String {
        switch self {
        case .normal:   "normal"
        case .downward: "downward"
        case .inverse:  "inverse"
        case .upward:   "upward"
        }
    }
}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: - Previews


#Preview("Default", traits: .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var wideWidth: Double = 200
    @Previewable @State var tallHeight: Double = 200

    Slider.captioned(
        "Wide Width",
        value: $wideWidth,
        in: 0...400,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger)
    Slider.captioned(
        "Tall Heigth",
        value: $tallHeight,
        in: 0...400,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger)

    TransposeLayout(orientation: .downward) {
        CaptionRectangle(
            "Wide", color: .brown, size: .init(width: wideWidth, height: 100),
            traits: .alignment(.topLeading))
        CaptionRectangle(
            "Tall", color: .yellow, size: .init(width: 100, height: tallHeight),
            traits: .alignment(.topTrailing))
    }
    .debugGeometry(.size, .alignment(.outerBottom))
    .maxSizeFrame()

    DashedDivider()
    Text.caption("Transposed View")

    TransposeLayout(orientation: .downward) {
        CaptionRectangle(
            "Wide", color: .brown, size: .init(width: wideWidth, height: 100),
            traits: .alignment(.topLeading)
        )
        CaptionRectangle(
            "Tall", color: .yellow, size: .init(width: 100, height: tallHeight),
            traits: .alignment(.topTrailing)
        )
    }
    .rotationEffect(.turn(1/4))
    .debugGeometry(.size, .alignment(.outerBottom))
    .maxSizeFrame()
}


// MARK: Text

#Preview("Text", traits: .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var wordCount: Double = 10
    @Previewable @State var fixedWidth: Double = 200
    @Previewable @State var fixedHeight: Double = 200

    Slider.captioned(
        "Word count",
        value: $wordCount,
        in: 0...100,
        valueFormat: .arithmeticRoundedInteger)
    Slider.captioned(
        "Fixed Width",
        value: $fixedWidth,
        in: 0...200,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger)
    Slider.captioned(
        "Fixed Height",
        value: $fixedHeight,
        in: 0...200,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger)

    DashedDivider()

    VisibleSpacer()

    let textString = Strings.loremIpsum(words: wordCount.rounded().asInt)
    TransposeLayout(orientation: .downward) {
        Text(verbatim: textString)
    }
    .debugGeometry(.size, .alignment(.outerBottom))
    .frame(size: [fixedWidth, fixedHeight])
    .border(.gray.tertiary, width: 2)
    .expandingWidthFrame(height: 200)

    DashedDivider()
    Text.caption("Transposed Text")

    TransposeLayout(orientation: .downward) {
        Text(verbatim: textString)
    }
    .rotationEffect(.turn(1/4))
    .debugGeometry(.size, .alignment(.outerBottom))
    .frame(size: [fixedWidth, fixedHeight])
    .border(.gray.tertiary, width: 2)
    .expandingWidthFrame(height: 200)

    VisibleSpacer()
}


// MARK: Interactive

#Preview("Interactive", traits: .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var string: String = Strings.loremIpsum(words: 5)

    PreviewCaption("""
        `.rotationEffect` actually rotates the hit-testing areas of the rotated content. Text views
        and buttons behave correctly when transposed and rotated.
        """)

    let view = Group {
        HStack {
            TextField("Text Field", text: $string)
            Button("Button", systemImage: "ladybug") {
                print("Button tapped")
            }
            .buttonStyle(.borderedProminent)
        }
    }

    TransposeLayout(orientation: .downward) {
        view
    }
    .debugGeometry(.size, .alignment(.outerBottom))
    .maxSizeFrame()

    DashedDivider()
    Text.caption("Transposed Views")

    TransposeLayout(orientation: .downward) { view }
    .rotationEffect(.turn(1/4))
    .debugGeometry(.size, .alignment(.outerBottom))
    .maxSizeFrame()
}


// MARK: Transpose

#Preview("Transpose", traits: .spacing(30)) {
    ForEach(hashing: TransposeOrientation.allCases) { orientation in
        Text("Sphinx of\nBlack Quartz")
        .transposeLayout(orientation)
        .floatingCaption(verbatim: orientation.displayName.capitalized, alignment: .outerBottomTrailing, .colorStyle(.cyan))
    }
    .font(.title)
}


#Preview("Animated", traits: .spacing(30)) {
    @Previewable @State var orientation: TransposeOrientation = .upward

    ForEach(hashing: TransposeOrientation.allCases) { targetOrientation in
        Button(targetOrientation.displayName.capitalized) {
            withAnimation {
                orientation = targetOrientation
            }
        }
    }

    VStack {
        Image(systemName: "rainbow")
        HStack {
            Image(systemName: "tortoise.fill")
            Text("Sphinx of\nBlack Quartz")
            .transposeLayout(orientation)
            .floatingCaption(verbatim: orientation.displayName.capitalized, alignment: .outerTrailingUnder, .colorStyle(.cyan))
            Image(systemName: "hare.fill")
        }
        Image(systemName: "mountain.2")
    }

    .font(.title)

}



// FIXME: Add snapshot tests for:
// Transposed text with limited width
// Transposed text with fixed size
// Transposed rectangle with constrained width or heigth
// Rectangle with height fixed inside layout, and height fixed outside layout.
// With Width.
