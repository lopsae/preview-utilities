//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// Rectangle view configured with stroke, fill, floating caption, and optionally fixed size.
public struct CaptionRectangle<FillStyle, StrokeStyle>: View
where
    FillStyle: ShapeStyle,
    StrokeStyle: ShapeStyle
{

    let captionSource: TextSource?
    let fill: FillStyle
    let stroke: StrokeStyle
    let width: CGFloat?
    let height: CGFloat?
    let borderWidth: CGFloat
    let flatTraits: [CaptionRectangleTrait]


    // FIXME: Rethink inits:
    /// key, alignment, color, width, height, traits
    /// verbatim
    /// key, alignment, color, size, traits


    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        borderWidth: CGFloat = 1,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        traits: some Sequence<CaptionRectangleTrait>
    ) {
        self.captionSource = .localizedKey(localizedKey)
        self.fill        = fill
        self.stroke      = stroke
        self.width       = width
        self.height      = height
        self.borderWidth = borderWidth
        self.flatTraits  = traits.flattenTraits()
    }


    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        borderWidth: CGFloat = 1,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        traits: CaptionRectangleTrait...
    ) {
        self.init(
            localizedKey, fill: fill, stroke: stroke, borderWidth: borderWidth,
            width: width, height: height, traits: traits)
    }


    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        borderWidth: CGFloat = 1,
        size: CGSize,
        traits: CaptionRectangleTrait...
    ) {
        self.init(
            localizedKey, fill: fill, stroke: stroke, borderWidth: borderWidth,
            width: size.width, height: size.height,
            traits: traits)
    }


    public init(
        _ localizedKey: LocalizedStringKey,
        color: Color,
        borderWidth: CGFloat = 1,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        traits: CaptionRectangleTrait...
    )
        where FillStyle == AnyShapeStyle, StrokeStyle == AnyShapeStyle
    {
//        let gradient =
        self.init(
            localizedKey,
            fill: AnyShapeStyle(color.gradient.tertiary),
            stroke: AnyShapeStyle(color.secondary),
            borderWidth: borderWidth,
            width: width, height: height, traits: traits)
    }


    public init(
        _ localizedKey: LocalizedStringKey,
        color: Color,
        borderWidth: CGFloat = 1,
        size: CGSize,
        traits: CaptionRectangleTrait...
    )
        where FillStyle == AnyShapeStyle, StrokeStyle == AnyShapeStyle
    {
        self.init(
            localizedKey,
            fill: AnyShapeStyle(color.gradient.tertiary),
            stroke: AnyShapeStyle(color.secondary),
            borderWidth: borderWidth,
            width: size.width, height: size.height,
            traits: traits)
    }


    @_documentation(visibility: internal)
    public var body: some View {
        RoundedRectangle(cornerRadius: SpacingDefaults.padding / 3)
        .fill(fill)
        .strokeBorder(stroke, lineWidth: borderWidth)
        .frame(width: width, height: height)
        .geometryReaderOverlay { geometry in
            let alignment = flatTraits.alignment ?? .center
            let spacing: CGFloat = alignment.key == .inner
                ? borderWidth + 2
                : 2
            FloatingAlignedContainer(alignment: alignment, spacing: spacing) { alignments in
                VStack(alignment: alignments.content.horizontal) {
                    // Caption.
                    if let captionSource {
                        captionSource.text
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }

                    // TODO: Code shared with FloatingCaption and DebugGeometry. Think to DRY.
                    // Maybe a style for geometryProxy?

                    // Width, Height, or Size.
                    Group {
                        let fractionLength: FloatingPointFormatStyle<Double> = .fractionLength(2)
                        if flatTraits.containsCase(.width) && flatTraits.containsCase(.height) {
                            let formattedWidth = geometry.size.width.formatted(fractionLength)
                            let formattedHeight = geometry.size.height.formatted(fractionLength)
                            Text("size: \(formattedWidth), \(formattedHeight)")
                        } else if flatTraits.containsCase(.width) {
                            let formattedWidth = geometry.size.width.formatted(fractionLength)
                            Text("width: \(formattedWidth)")
                        } else if flatTraits.containsCase(.height) {
                            let formattedHeight = geometry.size.height.formatted(fractionLength)
                            Text("height: \(formattedHeight)")
                        }
                    } // Group
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)

                } // VStack
                .fixedSize()
                .border(flatTraits.containsCase(.drawsCaptionBorder) ? AnyShapeStyle(.tertiary) : AnyShapeStyle(.clear))
            } // FloatingAlignedContainer
        } // geometryReaderOverlay
    }

}


// MARK: - Traits

// This trait implementation is an experimental configuration object solely based on a collection of
// enumeration values, in contrast to a structure containing all properties like
// `DebugGeometryModifier.Configuration`.
//
// This approach is chosen for the following reasons:
// + CaptionRectangle is designed to have its styles defined through generics. A configuration
//   object cannot support generic styles, since the style would be locked to a specific type.
// + CaptionRectangle keeps some of its configuration directly on its instance, and the traits
//   are intended as additional modifications that can be defined through the existence of the
//   trait, or the last value of a trait.
//
// In general, a ``ConfigurationTrait`` is preferable in almost all cases. This implementation is
// kept as an example of an alternate structure.

/// Customizations that can be applied to a `CaptionRectangle`.
public enum CaptionRectangleTrait: IdentifiableCase {

    // FIXME: rename to displayWidth.
    /// Prints the width of the owner view along the text caption.
    case width

    // FIXME: rename to displayWidth.
    /// Prints the height of the owner view along the text caption.
    case height

    /// Aligns the caption to the given floating alignment.
    case alignment(FloatingAlignment)

    /// Enables drawing a border around the caption.
    ///
    /// Used internally for alignment visualization and debugging.
    case drawsCaptionBorder

    /// Applies the associated traits.
    case traits([Self])


    /// Enumeration to identify each trait case.
    @_documentation(visibility: internal)
    public enum Case {
        case width, height
        case alignment
        case drawsCaptionBorder
        case traits
    }


    /// Identifier of the trait case.
    @_documentation(visibility: internal)
    public var `case`: Case {
        switch self {
        case .width:              .width
        case .height:             .height
        case .alignment:          .alignment
        case .drawsCaptionBorder: .drawsCaptionBorder
        case .traits:             .traits
        }
    }

    /// Prints the width and height of the owner view along the text caption.
    public static let size: Self = .traits([.width, .height])

}


// MARK: - Trait Collection

extension Sequence where Element == CaptionRectangleTrait {

    func flattenTraits() -> [Element] {
        return self.flatMap { trait in
            guard case .traits(let traits) = trait else {
                return [trait]
            }
            return traits.flattenTraits()
        }
    }

}


// For case with an associated value, there needs to be a helper function to extract the last
// value of that case. This means that traits of a given type cannot be additive or build on top
// of each other.

// The behaviour of the trait becomes either one of presence: A trait is activated if it is present
// in the collection of traits.
// Or by overwrite: the last present trait is the active configuration.

extension BidirectionalCollection where Element == CaptionRectangleTrait {

    var alignment: FloatingAlignment? {
        let caseInstance = lastCase(.alignment)
        if case .alignment(let alignment) = caseInstance {
            return alignment
        }
        return nil
    }

}


// MARK: - Preview


#Preview("Default", traits: .iPhoneProSizeForcedLayout) {
    CaptionRectangle(
        "Only Size",
        width: 150, height: 100,
        traits: .height)

    CaptionRectangle(
        "With Fill",
        fill: .cyan.gradient.tertiary,
        width: 150, height: 100,
        traits: .width)

    CaptionRectangle(
        "With Fill,\nClear Stroke",
        fill: .mint.gradient.tertiary,
        stroke: .clear,
        width: 150, height: 100,
        traits: .height)

    CaptionRectangle(
        "With Fill & Stroke",
        fill: .mint.gradient.tertiary,
        stroke: .teal,
        width: 150, height: 100,
        traits: .height)

    CaptionRectangle(
        "Border Width",
        fill: .mint.gradient.tertiary,
        stroke: .teal,
        borderWidth: 4,
        width: 150, height: 100,
        traits: .height)
}


#Preview("Aligned", traits: .iPhoneProSizeForcedLayout) {
    CaptionRectangle(
        "Top Leading\nCaption",
        color: .mint,
        size: [150, 100],
        traits: .alignment(.topLeading), .height)

    CaptionRectangle(
        "Bottom Trailing\nCaption",
        color: .mint,
        size: [150, 100],
        traits: .alignment(.bottomTrailing), .height)

    CaptionRectangle(
        "Leading Top\nCaption",
        color: .mint,
        size: [150, 100],
        traits: .alignment(.outerLeadingTop), .height)

    CaptionRectangle(
        "Trailing\nCaption",
        color: .mint,
        size: [150, 100],
        traits: .alignment(.outerTrailing), .height)

    CaptionRectangle(
        "Leading Under\nCaption",
        color: .mint,
        size: [150, 100],
        traits: .alignment(.outerLeadingUnder), .height)
}


#Preview("Border", traits: .fixedHeaderFooter) {
    @Previewable @State var borderWidth: CGFloat = 8

    Slider.captioned(
        "Border Width",
        value: $borderWidth,
        in: 1...16,
        currentValueFormat: .fractionLength(2),
        boundsValueFormat: .arithmeticRoundedInteger
    )

    VisibleSpacer()

    ZStack {
        ForEach(FloatingAlignment.allCases) { alignment in
            let stroke: Color = alignment == .center ? .mint : .clear
            CaptionRectangle(
                "aligned\n\(alignment.abbreviatedName)\ncontent",
                fill: .clear, stroke: stroke,
                borderWidth: borderWidth, size: .square(of: 200),
                traits: .alignment(alignment), .drawsCaptionBorder
            )
        }
    }

    VisibleSpacer()
}
