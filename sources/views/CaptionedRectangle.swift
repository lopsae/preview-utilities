//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// Rectangle configured with stroke, fill, floating caption, and framing.
///
/// Convenience view to create a styled rounded rectangle with a caption. The view expands to the
/// available space by default, a ``Framing`` can be provided to constrain its size. The caption
/// can also display the view size.
public struct CaptionedRectangle<FillStyle, StrokeStyle>: View
where
    FillStyle: ShapeStyle,
    StrokeStyle: ShapeStyle
{

    typealias Defaults = CaptionedRectangleDefaults

    let captionSource: TextSource?
    let fill: FillStyle
    let stroke: StrokeStyle
    let framing: Framing
    let flatTraits: [CaptionedRectangleTrait]


    // MARK: Inits


    init(
        source: TextSource,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        frame framing: Framing = .unconstrained,
        traits: some Sequence<CaptionedRectangleTrait>
    ) {
        self.captionSource = source
        self.fill        = fill
        self.stroke      = stroke
        self.framing     = framing
        self.flatTraits = traits.flattenTraits()
    }


    /// Creates a rectangle view with the given localized key and styles.
    ///
    /// The traits are applied in order. Later traits may override earlier ones depending on the
    /// configuration each trait modifies.
    ///
    /// - Parameters:
    ///   - localizedKey: The localized key to display as caption.
    ///   - fill: The rectangle fill style; defaults to `gray.tertiary`.
    ///   - stroke: The rectangle stroke style; defaults to `tertiary`.
    ///   - framing: The framing for the rectangle size, defaults to `unconstrained`.
    ///   - traits: The traits to customize the rectangle.
    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        frame framing: Framing = .unconstrained,
        traits: CaptionedRectangleTrait...
    ) {
        self.captionSource = .localizedKey(localizedKey)
        self.fill        = fill
        self.stroke      = stroke
        self.framing     = framing
        self.flatTraits = traits.flattenTraits()
    }


    /// Creates a rectangle view with the given string caption and styles.
    ///
    /// The traits are applied in order. Later traits may override earlier ones depending on the
    /// configuration each trait modifies.
    ///
    /// - Parameters:
    ///   - string: The string to display as caption.
    ///   - fill: The rectangle fill style; defaults to `gray.tertiary`.
    ///   - stroke: The rectangle stroke style; defaults to `tertiary`.
    ///   - framing: The framing for the rectangle size, defaults to `unconstrained`.
    ///   - traits: The traits to customize the rectangle.
    public init(
        verbatim string: String,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        frame framing: Framing = .unconstrained,
        traits: CaptionedRectangleTrait...
    ) {
        self.captionSource = .verbatim(string)
        self.fill        = fill
        self.stroke      = stroke
        self.framing     = framing
        self.flatTraits = traits.flattenTraits()
    }


    /// Creates a rectangle view with the given localized key and style based on a color.
    ///
    /// The rectangle uses `color` tertiary gradient as fill, and secondary as stroke.
    ///
    /// The traits are applied in order. Later traits may override earlier ones depending on the
    /// configuration each trait modifies.
    ///
    /// - Parameters:
    ///   - localizedKey: The localized key to display as caption.
    ///   - color: The color to use for the rectangle fill and stroke styles.
    ///   - framing: The framing for the rectangle size, defaults to `unconstrained`.
    ///   - traits: The traits to customize the rectangle.
    public init(
        _ localizedKey: LocalizedStringKey,
        color: Color,
        frame framing: Framing = .unconstrained,
        traits: CaptionedRectangleTrait...
    )
        where FillStyle == AnyShapeStyle, StrokeStyle == AnyShapeStyle
    {
        self.init(
            source: .localizedKey(localizedKey),
            fill: AnyShapeStyle(color.gradient.tertiary),
            stroke: AnyShapeStyle(color.secondary),
            frame: framing,
            traits: traits
        )
    }


    /// Creates a rectangle view with the given caption string and style based on a color.
    ///
    /// The rectangle uses `color` tertiary gradient as fill, and secondary as stroke.
    ///
    /// The traits are applied in order. Later traits may override earlier ones depending on the
    /// configuration each trait modifies.
    ///
    /// - Parameters:
    ///   - string: The string to display as caption.
    ///   - color: The color to use for the rectangle fill and stroke styles.
    ///   - framing: The framing for the rectangle size, defaults to `unconstrained`.
    ///   - traits: The traits to customize the rectangle.
    public init(
        verbatim string: String,
        color: Color,
        frame framing: Framing = .unconstrained,
        traits: CaptionedRectangleTrait...
    )
        where FillStyle == AnyShapeStyle, StrokeStyle == AnyShapeStyle
    {
        self.init(
            source: .verbatim(string),
            fill: AnyShapeStyle(color.gradient.tertiary),
            stroke: AnyShapeStyle(color.secondary),
            frame: framing,
            traits: traits
        )
    }


    @available(*, deprecated, message: "Use initializers with `frame` parameter.")
    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        borderWidth: CGFloat = 1,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        traits: some Sequence<CaptionedRectangleTrait>
    ) {
        self.captionSource = .localizedKey(localizedKey)
        self.fill        = fill
        self.stroke      = stroke
        self.framing = .init(width: width, height: height)
        let collectedTraits: [CaptionedRectangleTrait] = [
            .borderWidth(borderWidth),
            .traits(traits)
        ]
        self.flatTraits = collectedTraits.flattenTraits()
    }


    @available(*, deprecated, message: "Use initializers with `frame` parameter.")
    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        borderWidth: CGFloat = 1,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        traits: CaptionedRectangleTrait...
    ) {
        self.init(
            localizedKey, fill: fill, stroke: stroke, borderWidth: borderWidth,
            width: width, height: height, traits: traits)
    }


    @available(*, deprecated, message: "Use initializers with `frame` parameter.")
    public init(
        _ localizedKey: LocalizedStringKey,
        fill: FillStyle = .gray.gradient.tertiary,
        stroke: StrokeStyle = .tertiary,
        borderWidth: CGFloat = 1,
        size: CGSize,
        traits: CaptionedRectangleTrait...
    ) {
        self.init(
            localizedKey, fill: fill, stroke: stroke, borderWidth: borderWidth,
            width: size.width, height: size.height,
            traits: traits)
    }

    @available(*, deprecated, message: "Use initializers with `frame` parameter.")
    public init(
        _ localizedKey: LocalizedStringKey,
        color: Color,
        borderWidth: CGFloat = 1,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        traits: CaptionedRectangleTrait...
    )
        where FillStyle == AnyShapeStyle, StrokeStyle == AnyShapeStyle
    {
        self.init(
            localizedKey,
            fill: AnyShapeStyle(color.gradient.tertiary),
            stroke: AnyShapeStyle(color.secondary),
            borderWidth: borderWidth,
            width: width, height: height, traits: traits)
    }


    @available(*, deprecated, message: "Use initializers with `frame` parameter.")
    public init(
        _ localizedKey: LocalizedStringKey,
        color: Color,
        borderWidth: CGFloat = 1,
        size: CGSize,
        traits: CaptionedRectangleTrait...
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


    // MARK: Body

    @_documentation(visibility: internal)
    public var body: some View {
        let borderWidth: CGFloat = flatTraits.borderWidth ?? Defaults.borderWidth
        let drawsCaptionBorder = flatTraits.containsCase(.drawsCaptionBorder)
        let drawsAlignmentGuides = flatTraits.containsCase(.drawAlignmentGuides)

        RoundedRectangle(cornerRadius: Defaults.cornerRadius)
        .fill(fill)
        .strokeBorder(stroke, lineWidth: borderWidth)
        .frame(framing: framing)
        .geometryReaderOverlay { geometry in
            let alignment = flatTraits.alignment ?? .center
            let rotation = flatTraits.rotation ?? .identity
            let spacing: CGFloat = alignment.key == .inner
                ? borderWidth + 2
                : 2
            FloatingAlignedContainer(alignment: alignment, spacing: spacing, rotation: rotation) { alignments in
                VStack(alignment: alignments.content.horizontal) {
                    // Caption.
                    if let captionSource {
                        captionSource.text
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }

                    // FIXME: Code shared with FloatingCaption and DebugGeometry. Think to DRY.
                    // Maybe a style for geometryProxy?

                    // Width, Height, or Size.
                    Group {
                        let fractionLength: FloatingPointFormatStyle<Double> = .fractionLength(2)
                        if flatTraits.containsCase(.displayWidth) && flatTraits.containsCase(.displayHeight) {
                            let formattedWidth = geometry.size.width.formatted(fractionLength)
                            let formattedHeight = geometry.size.height.formatted(fractionLength)
                            Text("size: \(formattedWidth), \(formattedHeight)")
                        } else if flatTraits.containsCase(.displayWidth) {
                            let formattedWidth = geometry.size.width.formatted(fractionLength)
                            Text("width: \(formattedWidth)")
                        } else if flatTraits.containsCase(.displayHeight) {
                            let formattedHeight = geometry.size.height.formatted(fractionLength)
                            Text("height: \(formattedHeight)")
                        }
                    } // Group
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)

                } // VStack
                .fixedSize()
                .border(.if(drawsCaptionBorder, then: .tertiary, else: .clear))
                .debugAlignmentGuide(alignments.content, .visible(drawsAlignmentGuides))
            } // FloatingAlignedContainer
        } // geometryReaderOverlay
    }

}


// MARK: - Defaults & Alias

@available(*, deprecated, renamed: "CaptionedRectangle", message: "Use `CaptionedRectangle` instead.")
public typealias CaptionRectangle = CaptionedRectangle


enum CaptionedRectangleDefaults {

    static let borderWidth: CGFloat = .one
    static let cornerRadius: CGFloat = 16/2

}


// MARK: - Traits

// This trait implementation is an experimental configuration object solely based on a collection of
// enumeration values, in contrast to a structure containing all properties like
// `DebugGeometryModifier.Configuration`.
//
// This approach is chosen for the following reasons:
// + CaptionedRectangle is designed to have its styles defined through generics. A configuration
//   object cannot support generic styles, since the style would be locked to a specific type.
// + CaptionedRectangle keeps some of its configuration directly on its instance, and the traits
//   are intended as additional modifications that can be defined through the existence of the
//   trait, or the last value of a trait.
//
// In general, a ``ConfigurationTrait`` is preferable in almost all cases. This implementation is
// kept as an example of an alternate structure.

/// Customizations that can be applied to a `CaptionedRectangle`.
public enum CaptionedRectangleTrait: IdentifiableCase {

    /// Displays the width of the owner view along the text caption.
    case displayWidth

    /// Displays the height of the owner view along the text caption.
    case displayHeight

    /// Aligns the caption to the given floating alignment.
    case alignment(FloatingAlignment)

    /// Rotates the caption to the given rotation.
    case rotation(LayoutRotation)

    /// Sets the rectangle border width to the given value.
    case borderWidth(CGFloat)

    /// Enables drawing a border around the caption.
    ///
    /// Used internally for alignment visualization and debugging.
    case drawCaptionBorder


    /// Enables drawing the alignment guides of the caption.
    ///
    /// Used internally for alignment visualization and debugging.
    case drawAlignmentGuides

    /// Applies the associated traits.
    case traits(any Sequence<Self>)


    /// Enumeration to identify each trait case.
    @_documentation(visibility: internal)
    public enum Case {
        case displayWidth, displayHeight
        case alignment, rotation
        case borderWidth
        case drawsCaptionBorder, drawAlignmentGuides
        case traits
    }


    /// Identifier of the trait case.
    @_documentation(visibility: internal)
    public var `case`: Case {
        switch self {
        case .displayWidth:        .displayWidth
        case .displayHeight:       .displayHeight
        case .alignment:           .alignment
        case .rotation:            .rotation
        case .borderWidth:         .borderWidth
        case .drawCaptionBorder:   .drawsCaptionBorder
        case .drawAlignmentGuides: .drawAlignmentGuides
        case .traits:              .traits
        }
    }

    /// Displays the width and height of the owner view along the text caption.
    public static let displaySize: Self = .traits([.displayWidth, .displayHeight])

    @available(*, deprecated, renamed: "displayWidth")
    public static let width: Self = .displayWidth
    @available(*, deprecated, renamed: "displayHeight")
    public static let height: Self = .displayHeight
    @available(*, deprecated, renamed: "displaySize")
    public static let size: Self = .displaySize

}


// MARK: - Trait Collection

extension Sequence where Element == CaptionedRectangleTrait {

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

extension BidirectionalCollection where Element == CaptionedRectangleTrait {

    var alignment: FloatingAlignment? {
        let caseInstance = lastCase(.alignment)
        if case .alignment(let value) = caseInstance {
            return value
        }
        return nil
    }


    var rotation: LayoutRotation? {
        let caseInstance = lastCase(.rotation)
        if case .rotation(let value) = caseInstance {
            return value
        }
        return nil
    }


    var borderWidth: CGFloat? {
        let caseInstance = lastCase(.borderWidth)
        if case .borderWidth(let value) = caseInstance {
            return value
        }
        return nil
    }

}


// MARK: - Preview


#Preview("Default", traits: .iPhoneProSizeForcedLayout) {
    CaptionedRectangle(
        "Only *Size*",
        frame: [150, 100],
        traits: .displayHeight)
    CaptionedRectangle(
        "With Fill,\nClear Stroke",
        fill: .mint.gradient.tertiary,
        stroke: .clear,
        frame: [150, 100],
        traits: .displayHeight)

    CaptionedRectangle(
        "With _Color_",
        color: .mint,
        frame: [150, 100],
        traits: .displayHeight)
    CaptionedRectangle(
        verbatim: "_Verbatim_ String",
        color: .blue,
        frame: [150, 100],
        traits: .displayHeight)
    CaptionedRectangle(
        "Transposed",
        color: .blue,
        frame: [150, 100],
        traits: .displayHeight, .rotation(.upward))
}


// MARK: Aligned

#Preview("Aligned", traits: .iPhoneProSizeForcedLayout) {
    CaptionedRectangle(
        "Top Leading\nCaption",
        color: .mint,
        frame: [150, 100],
        traits: .alignment(.topLeading), .displayHeight)

    CaptionedRectangle(
        "Bottom Trailing\nCaption",
        color: .mint,
        frame: [150, 100],
        traits: .alignment(.bottomTrailing), .displayHeight)

    CaptionedRectangle(
        "Leading Top\nCaption",
        color: .mint,
        frame: [150, 100],
        traits: .alignment(.outerLeadingTop), .displayHeight)

    CaptionedRectangle(
        "Trailing\nCaption",
        color: .mint,
        frame: [150, 100],
        traits: .alignment(.outerTrailing), .displayHeight)

    CaptionedRectangle(
        "Leading Under\nCaption",
        color: .mint,
        frame: [150, 100],
        traits: .alignment(.outerLeadingUnder), .displayHeight)
}


// MARK: Border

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
            let stroke: AnyShapeStyle = .if(alignment == .center, then: .mint, else: .clear)
            CaptionedRectangle(
                "aligned\n\(alignment.abbreviatedName)\ncontent",
                fill: .clear, stroke: stroke,
                frame: .square(of: 200),
                traits: .alignment(alignment), .borderWidth(borderWidth),
                .drawAlignmentGuides
            )
        }
    }

    VisibleSpacer()
}


// MARK: Rotation

// FIXME: Join rotate and border previews.

#Preview("Rotation", traits: .fixedHeaderFooter) {
    @Previewable @State var rotation: LayoutRotation = .downward

    Picker("Layout Rotation", selection: $rotation, caseString: \.displayName.capitalized)
    .pickerStyle(.segmented)

    VisibleSpacer()

    ZStack {
        ForEach(FloatingAlignment.allCases) { alignment in
            let stroke: AnyShapeStyle = .if(alignment == .center, then: .mint, else: .clear)
            CaptionedRectangle(
                "aligned\n\(alignment.abbreviatedName)\ncontent",
                fill: .clear, stroke: stroke,
                frame: .square(of: 200),
                traits: .alignment(alignment),
                .rotation(rotation),
                .borderWidth(4),
                .drawAlignmentGuides
            )
        }
    }

    VisibleSpacer()
}
