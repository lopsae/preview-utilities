//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


// FUTURE: Figure out a dynamic shape around a caption. Rounded border that surrounds several `Text`s
// respecting each of their sizes. Make it a option/trait.


/// Overlays a floating caption aligned to a `FloatingAlignment`.
///
/// Displays in an overlay a caption text aligned to a specified ``FloatingAlignment``. The caption
/// text is configured to use its preferred size, not constrained to the size of the owner view. It
/// can be aligned to the center, any edge or corner, inside or outside, of the view's boundaries:
/// hence it _floats_ over the owner view attached to a relative position.
///
/// All content added by this modifier is layered in an overlay of the owner view; the original
/// layout is never modified.
///
/// Apply this modifier using ``SwiftUICore/View/floatingCaption(_:alignment:color:traits:)``:
/// ```swift
/// VStack {
///     RoundedRectangle(cornerRadius: 8)
///         .fill(.blue.gradient.secondary)
///         .frame(width: 120, height: 40)
///     RoundedRectangle(cornerRadius: 8)
///         .fill(.indigo.gradient.secondary)
///         .frame(width: 120, height: 40)
///         .floatingCaption(
///             "A outer trailing\nfloating caption",
///             alignment: .outerTrailing
///         )
/// }
/// ```
/// ![Floating caption with default configuration.](floating-caption-default)
///
///
/// ### Text and Alignment
///
/// The caption can be configured by passing ``Trait`` instances to ``SwiftUICore/View/floatingCaption(_:alignment:color:traits:)``,
/// the `alignment` parameter determines the position of the caption, and the `traits` allow further
/// customization.
///
/// Markdown formatting is supported in the given localized string key. The caption text treats the
/// localized key similar to `SwiftUICore/Text/init(_:tableName:bundle:comment:)`. See `SwiftUICore/Text`
/// for more information about localizing and formatting strings.
///
/// ```swift
/// RoundedRectangle(cornerRadius: 16)
/// .fill(.purple.gradient)
/// .frame(width: 80, height: 80)
/// .floatingCaption(
///     "A **Purple** square\nwith border",
///     alignment: .outerTrailingTop,
///     traits: .height,               // displays the height of the owner view
///     .borderStyle(.blue.secondary), // draws a border over the owner view
///     .borderWidth(2)                // sets the width of the border
/// )
/// ```
/// ![Floating caption with example traits and explanations.](floating-caption-traits-explained)
///
///
/// ### Borders and Styles
///
/// An inset border can be drawn around the owner view using the [`border`](doc:FloatingCaptionModifier/Trait/border)
/// trait for a default style, or the [`borderStyle(_:)`](doc:FloatingCaptionModifier/Trait/borderStyle(_:))
/// trait to provide the style for the border:
/// ```swift
/// Circle()
/// .fill(.tertiary)
/// .frame(width: 80, height: 80)
/// .floatingCaption(
///     "A `Circle` Shape",
///     alignment: .outerLeadingBottom,
///     traits: .borderWidth(4),
///     .captionStyle(.purple),
///     .borderStyle(.indigo.tertiary)
/// )
/// ```
/// ![Floating caption with example style and border.](floating-caption-style-and-border)
///
/// The foreground style of the caption text can be modified with the [`captionStyle(_:)`](doc:FloatingCaptionModifier/Trait/captionStyle(_:))
/// trait.
///
/// Both caption and border style can be set to the same style using the [`style(_:)`](doc:FloatingCaptionModifier/Trait/style(_:))
/// or to matching color styles with the `color` parameter of ``SwiftUICore/View/floatingCaption(_:alignment:color:traits:)``
/// or any [sibling function](doc:floating-caption-api#View-Extensions).
/// ```swift
/// Capsule()
/// .fill(.tertiary)
/// .frame(width: 160, height: 60)
/// .floatingCaption(
///     "A `Capsule` Shape",
///     alignment: .outerBottomLeading,
///     color: .indigo,
///     traits: .width, .borderWidth(4)
/// )
/// ```
/// ![Floating caption with matching color style for caption and border.](floating-caption-color-parameter)
///
/// ## Topics
///
/// ### Configuration
///
/// + ``Trait``
public struct FloatingCaptionModifier: ViewModifier {

    let captionSource: TextSource?
    let flatTraits: [Trait]


    /// Creates a modifier configured with the given traits.
    /// - Parameters:
    ///   - localizedKey: A Localized string key to display as caption.
    ///   - traits: The traits to configure the modifier.
    public init(
        localizedKey: LocalizedStringKey? = nil,
        traits: some BidirectionalCollection<Trait>
    ) {
        self.captionSource = localizedKey.map { .localizedKey($0) }
        self.flatTraits = traits.flattenTraits()
    }


    init(verbatim string: String, traits: [Trait]) {
        self.captionSource = .verbatim(string)
        self.flatTraits = traits.flattenTraits()
    }


    // MARK: Body

    @_documentation(visibility: internal)
    public func body(content: Content) -> some View {
        content.overlay {
            GeometryReader { geometry in
                let alignment = flatTraits.alignment ?? .inner(.center)
                let rotation = flatTraits.rotation ?? .identity
                // TODO: for internal alignments, padding should also consider the border width, when border is present!
                let padding: CGFloat? = flatTraits.containsCase(.padding)
                    ? flatTraits.padding // The trait can specify a nil value for a default padding.
                    : 2 // Default without trait.
                FloatingAlignedContainer(alignment: alignment, rotation: rotation) { alignments in
                    VStack(alignment: alignments.content.horizontal) {
                        let textStyle: any ShapeStyle = flatTraits.captionStyle ?? .secondary

                        // Caption.
                        if let captionSource {
                            captionSource.text
                            .font(.caption)
                            .foregroundStyle(textStyle)
                        }

                        // Width, Height, or Size.
                        let sizeStyle: GeometryProxyFormatStyles.SizeDebugString.Style?
                        = if flatTraits.containsCases(all: .width, .height) {
                            .size(labeled: true)
                        } else if flatTraits.containsCase(.width) {
                            .width(labeled: true)
                        } else if flatTraits.containsCase(.height) {
                            .height(labeled: true)
                        } else {
                            nil
                        }
                        if let sizeStyle {
                            Text(geometry.size, format: .sizeDebugString(sizeStyle))
                            .font(.caption.monospaced())
                            .foregroundStyle(AnyShapeStyle(textStyle))
                        }

                    } // VStack
                    .padding(.all, padding)
                    .fixedSize()
                } // FloatingAlignedContainer

                // Border.
                if let borderStyle = flatTraits.borderStyle {
                    let borderWidth = flatTraits.borderWidth ?? 1
                    let strokeStyle = flatTraits.strokeStyle ?? .solid(borderWidth)
                    Rectangle()
                    .strokeBorder(AnyShapeStyle(borderStyle), style: strokeStyle)
                }
            } // GeometryReader
        } // overlay
    }

}


// MARK: - Trait


extension FloatingCaptionModifier {

    // This trait implementation is an experimental configuration object solely based on an
    // enumeration, in contrast with a structure containing all properties like
    // `DebugGeometryModifier.Configuration`.

    /// Customizations that can be applied to a `FloatingCaptionModifier`.
    ///  
    /// Traits are passed to ``SwiftUICore/View/floatingCaption(_:alignment:color:traits:)`` or any [sibling function](doc:floating-caption-api#View-Extensions)
    /// to configure a floating caption overlay. All passed traits are applied in order: if multiple
    /// traits modify the same configuration, usually the last overwrites any former.
    ///
    /// ## Topics
    ///
    /// ### Layout Traits
    /// + ``padding(_:)``
    /// + ``zeroPadding``
    /// + ``systemPadding``
    /// + ``alignment(_:)``
    /// + ``rotation(_:)``
    ///
    /// ### Style Traits
    /// + ``captionStyle(_:)``
    /// + ``borderStyle(_:)``
    /// + ``colorStyle(_:)``
    /// + ``style(_:)``
    /// + ``borderWidth(_:)``
    /// + ``border``
    /// + ``strokeStyle(_:)``
    /// + ``shortDashBorder``
    /// + ``dashBorder``
    /// + ``dividerDashBorder(_:)``
    ///
    /// ### Geometry Traits
    /// + ``size``
    /// + ``height``
    /// + ``width``
    ///
    /// ### Utility Traits
    /// + ``traits(_:)``
    ///
    public enum Trait: IdentifiableCase {

        /// Pads the caption from the aligned edge.
        ///
        /// When omitted, a default padding of `2` is used.
        ///
        /// Providing a float value uses that value as padding, or using `nil` uses the default
        /// system padding.
        case padding(CGFloat? = nil)

        /// Prints the width of the owner view along the text caption.
        case width

        /// Prints the height of the owner view along the text caption.
        case height

        /// Sets the shape style for the text caption.
        case captionStyle(any ShapeStyle)

        /// Sets the shape style for the border.
        case borderStyle(any ShapeStyle)

        /// Sets the border line width.
        case borderWidth(CGFloat)

        /// Sets the stroke style for the border.
        ///
        /// This trait always takes precedence over ``borderWidth(_:)``.
        case strokeStyle(StrokeStyle)

        /// Aligns the caption to the given floating alignment.
        case alignment(FloatingAlignment)

        /// Rotates the caption to the given rotation.
        case rotation(LayoutRotation)

        /// Applies the associated traits.
        case traits([Trait])


        /// Enumeration to identify each trait case.
        @_documentation(visibility: internal)
        public enum Case {
            case padding
            case width, height
            case captionStyle, borderStyle, borderWidth
            case strokeStyle
            case alignment, rotation
            case traits
        }


        /// Identifier of the trait case.
        @_documentation(visibility: internal)
        public var `case`: Case {
            switch self {
            case .padding:      .padding
            case .width:        .width
            case .height:       .height
            case .captionStyle: .captionStyle
            case .borderStyle:  .borderStyle
            case .borderWidth:  .borderWidth
            case .strokeStyle:  .strokeStyle
            case .alignment:    .alignment
            case .rotation:     .rotation
            case .traits:       .traits
            }
        }

        /// Builds the default set of traits with the optional parameters of the `View` extension
        /// functions.
        static func buildDefault(alignment: FloatingAlignment?, color: Color?) -> [Self] {
            var result: [Self] = []
            if let alignment {
                result.append(.alignment(alignment))
            }
            if let color {
                result.append(.colorStyle(color))
            }
            return result
        }


        /// Configures the caption with the default border style.
        ///
        /// The default is `HierarchicalShapeStyle/quaternary`.
        public static let border: Trait = .borderStyle(.quaternary)

        /// Prints the width and height of the owner view along the text caption.
        public static let size: Trait = .traits([.width, .height])

        /// Pads to zero the caption from the aligned edge.
        public static let zeroPadding: Trait = .padding(.zero)

        /// Pads the caption from the aligned edge to the default system padding.
        public static let systemPadding: Trait = .padding(nil)

        /// Sets the shape style for the text caption and border.
        public static func style(_ style: some ShapeStyle) -> Trait {
            .traits([.captionStyle(style), .borderStyle(style)])
        }

        /// Configures the text caption and border with the given color.
        ///
        /// Sets the caption to the given color, and the border to its `secondary` hierarchical
        /// level.
        public static func colorStyle(_ color: Color) -> Trait {
            .traits([.captionStyle(color), .borderStyle(color.secondary)])
        }

        /// Sets a short dashed stroke style for the border.
        public static let shortDashBorder: Trait = .strokeStyle(.dashed(dashRatio: 2, spaceRatio: 2))

        /// Sets a dashed stroke style for the border.
        public static let dashBorder: Trait = .strokeStyle(.dashed(dashRatio: 8, spaceRatio: 8))

        /// Sets a dashed stroke style for the border similar to the `DashedDivider` stroke.
        ///
        /// - Parameter width: The width of the stroke.
        public static func dividerDashBorder(_ width: CGFloat) -> Trait {
            .strokeStyle(.dividerDash(width: width))
        }

    }

}


// For case with an associated value, there needs to be a helper function to extract the last
// value of that case. This means that traits of a given type cannot be additive or build on top
// of each other.
extension BidirectionalCollection where Element == FloatingCaptionModifier.Trait {

    func flattenTraits() -> [Element] {
        return self.flatMap { trait in
            guard case .traits(let traits) = trait else {
                return [trait]
            }
            return traits.flattenTraits()
        }
    }

    var captionStyle: (any ShapeStyle)? {
        let caseInstance = lastCase(.captionStyle)
        if case .captionStyle(let captionStyle) = caseInstance {
            return captionStyle
        }
        return nil
    }


    var borderStyle: (any ShapeStyle)? {
        let caseInstance = lastCase(.borderStyle)
        if case .borderStyle(let borderStyle) = caseInstance {
            return borderStyle
        }
        return nil
    }


    var borderWidth: CGFloat? {
        let caseInstance = lastCase(.borderWidth)
        if case .borderWidth(let borderWidth) = caseInstance {
            return borderWidth
        }
        return nil
    }


    var strokeStyle: StrokeStyle? {
        let caseInstance = lastCase(.strokeStyle)
        if case .strokeStyle(let strokeStyle) = caseInstance {
            return strokeStyle
        }
        return nil
    }


    var alignment: FloatingAlignment? {
        let caseInstance = lastCase(.alignment)
        if case .alignment(let alignment) = caseInstance {
            return alignment
        }
        return nil
    }


    var rotation: LayoutRotation? {
        let caseInstance = lastCase(.rotation)
        if case .rotation(let rotation) = caseInstance {
            return rotation
        }
        return nil
    }


    var padding: CGFloat? {
        let caseInstance = lastCase(.padding)
        if case .padding(let padding) = caseInstance {
            return padding
        }
        return nil
    }

}


// MARK: - View Extension


extension View {

    /// Layers in front of this view a floating caption.
    ///  
    /// Applies the ``FloatingCaptionModifier``, overlaying a floating caption configured with the
    /// given ``FloatingCaptionModifier/Trait`` instances.
    ///  
    /// ```swift
    /// RoundedRectangle(cornerRadius: 8)
    /// .fill(.purple.gradient)
    /// .frame(width: 80, height: 80)
    /// .floatingCaption("A Square Rectangle", alignment: .outerLeading, traits: .height)
    /// ```
    /// ![Floating caption with traits applied to a rectangle.](floating-caption-simple-traits)
    ///  
    /// The traits are applied in the order they are passed. Later traits may override earlier ones
    /// depending on the configuration each trait modifies.
    ///  
    /// - Returns: A view with a floating caption as foreground.
    /// - Parameters:
    ///   - key: Localized string key to display.
    ///   - alignment: The alignment of the caption; when `nil`, defaults to center alignment.
    ///   - color: The color to apply to caption and border: when `nil`, defaults to the `secondary`
    ///       style for caption, and no border style.
    ///   - traits: The traits to customize the floating caption.
    public func floatingCaption(
        _ key: LocalizedStringKey,
        alignment: FloatingAlignment? = nil,
        color: Color? = nil,
        traits: FloatingCaptionModifier.Trait...
    ) -> some View {
        let defaultTraits = FloatingCaptionModifier.Trait.buildDefault(
            alignment: alignment, color: color)
        return modifier(FloatingCaptionModifier(
            localizedKey: key, traits: defaultTraits + traits))
    }


    @_disfavoredOverload
    @available(*, deprecated, renamed: "floatingCaption(_:alignment:traits:)")
    public func floatingCaption(
        _ key: LocalizedStringKey,
        alignment: FloatingAlignment? = nil,
        _ traits: FloatingCaptionModifier.Trait...
    ) -> some View {
        let defaultTraits = FloatingCaptionModifier.Trait.buildDefault(
            alignment: alignment, color: nil)
        return modifier(FloatingCaptionModifier(localizedKey: key, traits: defaultTraits + traits))
    }


    /// Layers in front of this view a floating caption.
    ///
    /// Applies the ``FloatingCaptionModifier``, overlaying a floating caption configured with the
    /// given ``FloatingCaptionModifier/Trait`` instances.
    ///
    /// The traits are applied in the order they are passed. Later traits may override earlier ones
    /// depending on the configuration each trait modifies.
    ///
    /// - Returns: A view with a floating caption as foreground.
    /// - Parameters:
    ///   - key: Localized string key to display.
    ///   - traits: The traits to customize the floating caption.
    @_disfavoredOverload
    @available(*, deprecated, renamed: "floatingCaption(_:alignment:traits:)")
    public func floatingCaption(
        _ key: LocalizedStringKey,
        traits: some BidirectionalCollection<FloatingCaptionModifier.Trait>
    ) -> some View {
        // TODO: All properties, including caption, could be contained in the traits.
        modifier(FloatingCaptionModifier(localizedKey: key, traits: traits))
    }


    /// Layers in front of this view a floating caption with a given verbatim string.
    ///
    /// Applies the ``FloatingCaptionModifier``, overlaying a floating caption configured with the
    /// given ``FloatingCaptionModifier/Trait`` instances.
    ///
    /// The traits are applied in the order they are passed. Later traits may override earlier ones
    /// depending on the configuration each trait modifies.
    ///
    /// - Returns: A view with a floating caption as foreground.
    /// - Parameters:
    ///   - string: The string to display verbatim.
    ///   - alignment: The alignment of the caption; when `nil`, defaults to center alignment.
    ///   - color: The color to apply to caption and border: when `nil`, defaults to the `secondary`
    ///       style for caption, and no border style.
    ///   - traits: The traits to customize the floating caption.
    public func floatingCaption(
        verbatim string: String,
        alignment: FloatingAlignment? = nil,
        color: Color? = nil,
        traits: FloatingCaptionModifier.Trait...
    ) -> some View {
        let defaultTraits = FloatingCaptionModifier.Trait.buildDefault(
            alignment: alignment, color: color)
        return modifier(FloatingCaptionModifier(verbatim: string, traits: defaultTraits + traits))
    }

    @_disfavoredOverload
    @available(*, deprecated, renamed: "floatingCaption(verbatim:alignment:traits:)")
    public func floatingCaption(
        verbatim string: String,
        alignment: FloatingAlignment? = nil,
        _ traits: FloatingCaptionModifier.Trait...
    ) -> some View {
        let defaultTraits = FloatingCaptionModifier.Trait.buildDefault(
            alignment: alignment, color: nil)
        return modifier(FloatingCaptionModifier(verbatim: string, traits: defaultTraits + traits))
    }


    /// Layers in front of this view a floating caption with no caption.
    ///
    /// Applies the ``FloatingCaptionModifier``, overlaying a floating caption configured with the
    /// given ``FloatingCaptionModifier/Trait`` instances.
    ///
    /// The overlay can still draw a border over the owner view, and display a caption if geometry
    /// traits like ``FloatingCaptionModifier/Trait/size`` are passed.
    ///
    /// The traits are applied in the order they are passed. Later traits may override earlier ones
    /// depending on the configuration each trait modifies.
    ///
    /// - Returns: A view with a floating caption as foreground.
    /// - Parameters:
    ///   - alignment: The alignment of the caption; when `nil`, defaults to center alignment.
    ///   - color: The color to apply to caption and border: when `nil`, defaults to the `secondary`
    ///       style for caption, and no border style.
    ///   - traits: The traits to customize the floating caption.
    public func floatingCaption(
        alignment: FloatingAlignment? = nil,
        color: Color? = nil,
        traits: FloatingCaptionModifier.Trait...
    ) -> some View {
        let defaultTraits = FloatingCaptionModifier.Trait.buildDefault(
            alignment: alignment, color: color)
        return modifier(FloatingCaptionModifier(traits: defaultTraits + traits))
    }


    @_disfavoredOverload
    @available(*, deprecated, renamed: "floatingCaption(alignment:traits:)")
    public func floatingCaption(
        alignment: FloatingAlignment? = nil,
        _ traits: FloatingCaptionModifier.Trait...
    ) -> some View {
        let defaultTraits = FloatingCaptionModifier.Trait.buildDefault(
            alignment: alignment, color: nil)
        return modifier(FloatingCaptionModifier(traits: defaultTraits + traits))
    }

}


// MARK: - Previews


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeForcedLayout

}


// MARK: Default
#Preview("Default", traits: PreviewContent.layout) {
    Rectangle()
    .fill(.gray.gradient.quaternary)
    .frame(size: [40, 100])
    .floatingCaption("Tall Rectangle", traits: .height)

    Rectangle()
    .fill(.gray.gradient.quaternary)
    .frame(size: [150, 30])
    .floatingCaption(color: .indigo, traits: .width, .strokeStyle(.dividerDash()))
    .floatingCaption("No Caption", alignment: .outerTrailing)

    Rectangle()
    .fill(.gray.gradient.quaternary)
    .frame(size: [200, 100])
    .floatingCaption("Default Padding\n(no trait)", alignment: .innerLeading)
    .floatingCaption("Zero Padding",   alignment: .trailing,       traits: .zeroPadding)
    .floatingCaption("10 Padding",     alignment: .bottomLeading,  traits: .padding(10))
    .floatingCaption("System Padding", alignment: .bottomTrailing, traits: .systemPadding)

    RoundedRectangle(cornerRadius: 20)
    .fill(.gray.gradient.tertiary)
    .frame(squareOf: 100)
    .floatingCaption(verbatim:"_verbatim_", alignment: .center)
    .floatingCaption(
        "Outer", alignment: .outerBottom,
        traits: .size, .borderWidth(3),
        .captionStyle(.indigo), .borderStyle(.indigo.tertiary)
    )
}


// MARK: Strokes
#Preview("Strokes", traits: PreviewContent.layout) {
    let rectangle = RoundedRectangle(cornerRadius: 20)
    .fill(.gray.gradient.tertiary)
    .frame(size: [100, 50])

    rectangle.floatingCaption(
        "Default", alignment: .outerTrailing,
        color: .indigo
    )

    DashedDivider()

    rectangle.floatingCaption(
        "Short Dash", alignment: .outerTrailing,
        color: .indigo,
        traits: .shortDashBorder
    )

    rectangle.floatingCaption(
        "Regular Dash", alignment: .outerTrailing,
        color: .indigo,
        traits: .dashBorder
    )

    DashedDivider()

    rectangle.floatingCaption(
        "Divider Dash", alignment: .outerTrailing,
        color: .indigo,
        traits: .dividerDashBorder(1)
    )

    rectangle.floatingCaption(
        "Divider Dash 2", alignment: .outerTrailing,
        color: .indigo,
        traits: .dividerDashBorder(2)
    )

    rectangle.floatingCaption(
        "Divider Dash 4", alignment: .outerTrailing,
        color: .indigo,
        traits: .dividerDashBorder(4)
    )

}


// MARK: Rotation&Border


#Preview("Rotation&Border", traits: .fixedHeaderFooter) {
    @Previewable @State var rotation: LayoutRotation = .downward
    @Previewable @State var borderWidth: CGFloat = .one

    Picker("Layout Rotation", selection: $rotation, caseString: \.displayName.capitalized)
    .pickerStyle(.segmented)

    Slider.captioned(
        "Border Width", value: $borderWidth, in: 0...16,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    VisibleSpacer()

    FilledRectangle(.gray.gradient.tertiary, size: .square(of: 200))
    .overlay {
        ForEach(FloatingAlignment.allCases) { alignment in
            let borderStyle: AnyShapeStyle = .if(alignment == .center, then: .indigo, else: .clear)
            ClearRectangle()
            .floatingCaption(
                verbatim: alignment.multilineName,
                alignment: alignment,
                traits: .rotation(rotation),
                .borderStyle(borderStyle),
                .borderWidth(borderWidth)
            )
        }
    }

    VisibleSpacer()
}
