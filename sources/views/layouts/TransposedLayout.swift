//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI

// FUTURE: Can the layout expose the firstBaseLine and lastBaseline alignments through custom
// horizontal alignment properties?

// FIXME: Update docs.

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
public struct TransposedLayout: Layout {

    let isTransposed: Bool

    public init(isTransposed: Bool = true) {
        self.isTransposed = isTransposed
    }

    public func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let transposedProposal = isTransposed ? proposal.transposed : proposal
        let size = subviews.envelopingSize(for: transposedProposal)
        return isTransposed ? size.transposed : size
    }


    public func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        let transposedSize = isTransposed ? bounds.size.transposed : bounds.size
        let transposedProposal = ProposedViewSize(transposedSize)
        subviews.placeAll(at: bounds.centerPoint, anchor: .center, proposal: transposedProposal)
    }

}


// MARK: - View Extension


extension View {

    /// Transposes the view layout negotiations, and applies a rotation effect.
    public func transposeLayout(_ orientation: TransposeOrientation) -> some View {
        TransposedLayout(isTransposed: orientation.isTransposed) {
            self
        }.rotationEffect(orientation.rotationAngle, anchor: .center)
    }

}


// FIXME: Document.
// Identifies the orientations in which content can be transposed and rotated.
// `downward` and `inverse` transpose the content.
// `normal` does not transpose. `inverse` does not transpose, but content is rotated half a
// turn.

// Names to consider: TransposeRotation.
nonisolated
public enum TransposeOrientation: String, CaseIterable, SelfIdentifiable, Sendable {

    case normal
    case downward
    case inverse
    case upward

    public var rotationAngle: Angle {
        switch self {
        case .normal:   .zero
        case .downward: .turn(1/4)
        case .inverse:  .turn(-1/2)
        case .upward:   .turn(-1/4)
        }
    }

    // maybe: isTransposing
    public var isTransposed: Bool {
        switch self {
        case .normal, .inverse:  false
        case .upward, .downward: true
        }
    }

    public var transposing: Transposing? {
        switch self {
        case .normal:    nil
        case .downward: .downward
        case .inverse:   nil
        case .upward:   .upward
        }
    }

    public var nonTransposing: NonTransposing? {
        switch self {
        case .normal:   .normal
        case .downward:  nil
        case .inverse:  .inverse
        case .upward:    nil
        }
    }

    public var displayName: String { rawValue }

    public static let allTransposed: [Self] = [.downward, .upward]
    public static let allNonTransposed: [Self] = [.normal, .inverse]

}

extension TransposeOrientation {

    nonisolated
    public enum Transposing: String, CaseIterable, SelfIdentifiable, Sendable {
        case downward
        case upward

        var orientation: TransposeOrientation {
            switch self {
            case .downward: .downward
            case .upward:   .upward
            }
        }
    }

    nonisolated
    public enum NonTransposing: String, CaseIterable, SelfIdentifiable, Sendable {
        case normal
        case inverse

        var orientation: TransposeOrientation {
            switch self {
            case .normal:  .normal
            case .inverse: .inverse
            }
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
        "Tall Height",
        value: $tallHeight,
        in: 0...400,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger)

    let view = Group {
        CaptionRectangle(
            "Wide", color: .brown, size: .init(width: wideWidth, height: 100),
            traits: .alignment(.topLeading))
        CaptionRectangle(
            "Tall", color: .yellow, size: .init(width: 100, height: tallHeight),
            traits: .alignment(.topTrailing))
    }

    TransposedLayout { view }
    .debugGeometry(.size, .alignment(.outerBottom))
    .maxSizeFrame()

    DashedDivider()
    Text.caption("Transposed View")

    view.transposeLayout(.downward)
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
    let view = Text(verbatim: textString)

    TransposedLayout { view }
    .debugGeometry(.size, .alignment(.outerBottom))
    .frame(size: [fixedWidth, fixedHeight])
    .border(.gray.tertiary, width: 2)
    .expandingWidthFrame(height: 200)

    DashedDivider()
    Text.caption("Transposed Text")

    view.transposeLayout(.downward)
    .debugGeometry(.size, .alignment(.outerBottom))
    .frame(size: [fixedWidth, fixedHeight])
    .border(.gray.tertiary, width: 2)
    .expandingWidthFrame(height: 200)

    VisibleSpacer()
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


// MARK: Animated

#Preview("Animated", traits: .paddingSpacing, .fixedHeaderFooter) {
    @Previewable @State var orientation: TransposeOrientation = .upward

    Picker("Orientation", selection: $orientation, caseFormat: .property(\.displayName))
    .pickerStyle(.segmented)

    VisibleSpacer()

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
    .animation(.default, value: orientation)

    VisibleSpacer()
}


// MARK: Interactive

#Preview("Interactive", traits: .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var string: String = Strings.loremIpsum(words: 5)

    PreviewCaption("""
        `.rotationEffect` actually rotates the hit-testing areas of the rotated content. Text views
        and buttons behave correctly when transposed and rotated.
        """)

    let view = HStack {
        TextField("Text Field", text: $string)
        Button("Button", systemImage: "ladybug") {
            print("Button tapped")
        }
        .buttonStyle(.popCapsule)
    }

    TransposedLayout { view }
    .debugGeometry(.size, .alignment(.bottom))
    .maxSizeFrame()

    DashedDivider()
    Text.caption("Transposed Views")

    view.transposeLayout(.downward)
    .debugGeometry(.size, .alignment(.outerTrailingBottom))
    .maxSizeFrame()
}
