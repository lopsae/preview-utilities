//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI

// FUTURE: Can the layout expose the firstBaseLine and lastBaseline alignments through custom
// horizontal alignment properties?


/// A custom layout that transposes the width and height of its subviews.
///
/// This layout swaps the width and height in both the size proposal sent to the subviews and the
/// resulting size reported to the container view. This enables the transposed geometry of subviews
/// to participate in the layout negotiations.
///
/// This layout does not rotate the display of its content. Apply the `.rotationEffect` modifier to
/// visually rotate the subviews.
///
/// The subviews are arranged in the same manner as a centered `ZStack`.
nonisolated
public struct TransposedLayout: Layout {

    /// Indicates if the layout transposes its content.
    public let isTransposed: Bool

    /// Creates a layout that transposes the width and height of its content.
    ///
    /// - Parameter isTransposed: Indicates if the layout transposes its content.
    public init(isTransposed: Bool = true) {
        self.isTransposed = isTransposed
    }

    @_documentation(visibility: internal)
    public func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let transposedProposal = isTransposed ? proposal.transposed : proposal
        let size = subviews.envelopingSize(for: transposedProposal)
        return isTransposed ? size.transposed : size
    }


    @_documentation(visibility: internal)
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
    ///
    /// - Parameter rotation: The rotation to apply.
    /// - Returns: `self` with its layout transposed and visually rotated.
    public func rotateLayout(_ rotation: LayoutRotation) -> some View {
        TransposedLayout(isTransposed: rotation.isTransposed) {
            self
        }.rotationEffect(rotation.rotationAngle, anchor: .center)
    }

}


/// Rotations for which content can be transposed and rotated.
///
/// Identifies the transposing and angles to apply to a view to have its layout transposed with a
/// matching rotation effect.
nonisolated
public enum LayoutRotation: String, CaseIterable, SelfIdentifiable, Sendable {

    /// No rotation nor transposing is applied.
    case identity
    /// Transposes and rotates content by a quarter turn, clockwise.
    case downward
    /// Rotates content half a turn with no transposing.
    case inverse
    /// Transposes and rotates content by a quarter turn, counter-clockwise.
    case upward


    /// The angle for the rotation effect.
    public var rotationAngle: Angle {
        switch self {
        case .identity: .zero
        case .downward: .turn(1/4)
        case .inverse:  .turn(-1/2)
        case .upward:   .turn(-1/4)
        }
    }


    /// Indicates if this rotation enables layout transposing.
    public var isTransposed: Bool {
        switch self {
        case .identity, .inverse:  false
        case .upward, .downward: true
        }
    }


    /// The rotation grouped by wether it transposes the layout.
    public var transposition: Transposition {
        switch self {
        case .identity: .nonTransposing(.identity)
        case .downward: .transposing   (.downward)
        case .inverse:  .nonTransposing(.inverse)
        case .upward:   .transposing   (.upward)
        }
    }


    /// The equivalent transposing rotation.
    ///
    /// Returns `nil` for non-transposing rotations (``identity`` and ``inverse``).
    public var transposing: Transposing? {
        switch self {
        case .identity:  nil
        case .downward: .downward
        case .inverse:   nil
        case .upward:   .upward
        }
    }


    /// The equivalent non-transposing rotation.
    ///
    /// Returns `nil` for transposing rotations (``downward`` and ``upward``).
    public var nonTransposing: NonTransposing? {
        switch self {
        case .identity: .identity
        case .downward:  nil
        case .inverse:  .inverse
        case .upward:    nil
        }
    }

    /// The name of the rotation. Intended for development use.
    public var displayName: String { rawValue }

    /// The next rotation in clockwise order.
    ///
    /// The next rotation has an angle adding ¼ of a turn from `self`.
    public var next: Self {
        switch self {
        case .identity: .downward
        case .downward: .inverse
        case .inverse:  .upward
        case .upward:   .identity
        }
    }

    /// The previous rotation in clockwise order.
    ///
    /// The previous rotation has an angle subtracting ¼ of a turn from `self`.
    public var previous: Self {
        switch self {
        case .identity: .upward
        case .downward: .identity
        case .inverse:  .downward
        case .upward:   .inverse
        }
    }

    /// All transposed rotations.
    public static let allTransposed: [Self] = [.downward, .upward]

    /// All non-transposed rotations.
    public static let allNonTransposed: [Self] = [.identity, .inverse]

}


// MARK: - Transposition


extension LayoutRotation {

    /// Layout rotations grouped by whether it transposes the layout.
    ///
    /// This enumeration contains equivalent cases to ``LayoutRotation``grouped into transposable
    /// and non-transposable. ``LayoutRotation`` is kept as a flat enumeration to allow for flat
    /// `switch` statements, while this enumeration allows for specific transposition logic.
    nonisolated
    public enum Transposition: CaseIterable, SelfIdentifiable, Sendable {

        case transposing(Transposing)
        case nonTransposing(NonTransposing)

        /// The equivalent `LayoutRotation` instance.
        var rotation: LayoutRotation {
            switch self {
            case .transposing(let transposing):
                transposing.rotation
            case .nonTransposing(let nonTransposing):
                nonTransposing.rotation
            }
        }

        public static let allCases: [LayoutRotation.Transposition] = [
            Transposing.allCases.map { .transposing($0) },
            NonTransposing.allCases.map { .nonTransposing($0) }
        ].joined().toArray
    }

}


// MARK: - Transposing


extension LayoutRotation {

    /// Layout rotations for which content is transposed.
    nonisolated
    public enum Transposing: String, CaseIterable, SelfIdentifiable, Sendable {
        /// Transposes and rotates content by a quarter turn, clockwise.
        case downward
        /// Transposes and rotates content by a quarter turn, counter-clockwise.
        case upward

        /// The equivalent `LayoutRotation` instance.
        var rotation: LayoutRotation {
            switch self {
            case .downward: .downward
            case .upward:   .upward
            }
        }
    }

}


// MARK: - NonTransposing


extension LayoutRotation {

    /// Layout rotations for which content is not transposed.
    nonisolated
    public enum NonTransposing: String, CaseIterable, SelfIdentifiable, Sendable {
        /// No rotation nor transposing is applied.
        case identity
        /// Rotates content half a turn with no transposing.
        case inverse

        /// The equivalent `LayoutRotation` instance.
        var rotation: LayoutRotation {
            switch self {
            case .identity: .identity
            case .inverse:  .inverse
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
        CaptionedRectangle(
            "Wide", color: .brown, frame: [wideWidth, 100],
            traits: .alignment(.topLeading))
        CaptionedRectangle(
            "Tall", color: .yellow, frame: [100, tallHeight],
            traits: .alignment(.topTrailing))
    }

    TransposedLayout { view }
    .debugGeometry(.size, .alignment(.outerBottom))
    .expandingFrame()

    DashedDivider()
    Text.caption("Transposed View")

    view.rotateLayout(.downward)
    .debugGeometry(.size, .alignment(.outerBottom))
    .expandingFrame()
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

    view.rotateLayout(.downward)
    .debugGeometry(.size, .alignment(.outerBottom))
    .frame(size: [fixedWidth, fixedHeight])
    .border(.gray.tertiary, width: 2)
    .expandingWidthFrame(height: 200)

    VisibleSpacer()
}


// MARK: Transpose

#Preview("Transpose", traits: .spacing(30)) {
    ForEach(LayoutRotation.allCases) { rotation in
        Text("Sphinx of\nBlack Quartz")
        .rotateLayout(rotation)
        .floatingCaption(
            verbatim: rotation.displayName.capitalized,
            alignment: .outerBottomTrailing, color: .cyan
        )
    }
    .font(.title)
}


// MARK: Animated

#Preview("Animated", traits: .paddingSpacing, .fixedHeaderFooter) {
    @Previewable @State var rotation: LayoutRotation = .upward

    Picker("Rotation", selection: $rotation, caseFormat: .property(\.displayName))
    .pickerStyle(.segmented)

    VisibleSpacer()

    VStack {
        Image(systemName: "rainbow")
        HStack {
            Image(systemName: "tortoise.fill")
            Text("Sphinx of\nBlack Quartz")
            .rotateLayout(rotation)
            .floatingCaption(
                verbatim: rotation.displayName.capitalized,
                alignment: .outerTrailingUnder, color: .cyan
            )
            Image(systemName: "hare.fill")
        }
        Image(systemName: "mountain.2")
    }
    .font(.title)
    .animation(.default, value: rotation)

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
    .expandingFrame()

    DashedDivider()
    Text.caption("Transposed Views")

    view.rotateLayout(.downward)
    .debugGeometry(.size, .alignment(.outerTrailingBottom))
    .expandingFrame()
}
