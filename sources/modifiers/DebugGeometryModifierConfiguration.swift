//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension DebugGeometryModifier {

    /// Configuration of a `DebugGeometryModifier`.
    ///
    /// Contains the caption, border settings, geometry properties to display, and the floating
    /// alignment for the debug caption.
    ///
    /// Usually you don't build this object directly, instead one is created and configured using
    /// the [`Trait`](doc:Trait) instances passed to ``SwiftUICore/View/debugGeometry(_:)``.
    public struct Configuration {

        /// The visibility of all elements drawn in the geometry overlay.
        ///
        /// When set to `false` the modifier will draw no content.
        var isVisible: Bool = true

        /// The caption displayed along the geometry properties.
        var captionSource: TextSource? = nil

        /// The visibility of the inner borders.
        var innerBorderVisibility: Visibility = .visible

        /// The width of the inner border.
        ///
        /// Defaults to `4`, a quarter of the default iOS padding.
        var innerBorderWidth: CGFloat = 4

        /// The style of the inner border.
        var innerBorderStyle: AnyShapeStyle? = nil

        /// Enables the inner border to follow the container concentric corners.
        ///
        /// When set to `false`, the inner border is always draw as a plain rectangle ignoring
        /// concentric rounded corners. Concentric corners radii are still displayed normally in the
        /// debug caption.
        var innerBorderFollowsConcentricCorners: Bool = true

        /// The visibility of the outer border.
        var outerBorderVisibility: Visibility = .visible

        /// The width of the outer border.
        ///
        /// Defaults to `4`, a quarter of the default iOS padding.
        var outerBorderWidth: CGFloat = 4

        /// The style of the outer border.
        var outerBorderStyle: AnyShapeStyle? = nil

        /// The visibility of the safe area insets rectangles.
        var safeAreasVisibility: Visibility = .visible

        /// The style of the safe area insets rectangles.
        var safeAreasStyle: AnyShapeStyle? = nil

        /// The geometry properties displayed in the debug caption.
        var geometryProperties: GeometryProperties = .empty

        /// The alignment of the debug caption.
        var captionAlignment: FloatingAlignment = .topLeading

        /// Enables a border around the debug caption.
        ///
        /// Used to test caption alignment distance.
        internal var drawsCaptionBorder: Bool = false


        /// Creates a default configuration instance.
        public init() {}


        /// Creates a configuration by applying the given traits to a default instance.
        ///
        /// The traits are applied in order, with each trait updating the resulting instance of
        /// previously applied traits.
        public init(traits: [Trait]) {
            self.init()
            for trait in traits {
                trait.apply(to: &self)
            }
        }


        /// Indicates if the configuration displays any elements in the debug caption.
        var containsCaptionElements: Bool {
            !geometryProperties.isEmpty || captionSource != nil
        }

    }

}


// MARK: - GeometryProperties


extension DebugGeometryModifier.Configuration {

    nonisolated
    public struct GeometryProperties: OptionSet, IdentifiableShift, Sendable {
        public let rawValue: Int

        nonisolated
        public init(rawValue: Int) {
            self.rawValue = rawValue
        }

        public enum Shift: Int, CaseIterable, SelfIdentifiable {
            case width = 0,
                 height,
                 origin,
                 safeAreaInsets,
                 concentricCornerRadii
        }

        static let empty:                 Self = .init(rawValue: .zero)
        static let width:                 Self = .init(shift: .width)
        static let height:                Self = .init(shift: .height)
        static let origin:                Self = .init(shift: .origin)
        static let safeAreaInsets:        Self = .init(shift: .safeAreaInsets)
        static let concentricCornerRadii: Self = .init(shift: .concentricCornerRadii)

        static let size: Self = [.width, .height]
        static let allGeometry: Self = [.width, .height, .origin, .safeAreaInsets, .concentricCornerRadii]

        var sizeFormatComponents: GeometryProxyFormatStyles.SizeDebugString.Components {
            var components = GeometryProxyFormatStyles.SizeDebugString.Components.empty
            if contains(.width)  { components.insert(.width) }
            if contains(.height) { components.insert(.height) }
            return components
        }
    }

}


// MARK: - Trait


extension DebugGeometryModifier.Configuration {

    /// Customizations that can be applied to the configuration of a `DebugGeometryModifier`.
    ///  
    /// Traits are passed to ``SwiftUICore/View/debugGeometry(_:)`` or any [sibling function](doc:debug-geometry-api#View-Extensions)
    /// to build the [`Configuration`](doc:DebugGeometryModifier/Configuration) of a geometry overlay.
    ///
    /// The traits are applied in order to a default configuration. Later traits may override
    /// earlier ones depending on the configuration each trait modifies.
    ///
    ///
    /// ## Topics
    ///
    /// ### Geometry Properties Traits
    /// + ``allGeometry``
    /// + ``safeAreaInsets``
    /// + ``safeAreas``
    /// + ``concentricCornerRadii``
    /// + ``cornerRadii``
    /// + ``origin``
    /// + ``size``
    /// + ``height``
    /// + ``width``
    ///
    /// ### Visual Traits
    /// + ``visible(_:)``
    /// + ``hidden``
    /// + ``hideBorders``
    /// + ``hairline``
    /// + ``bordersWidth(_:)``
    /// + ``hideInnerBorder``
    /// + ``innerBorderWidth(_:)``
    /// + ``innerBorderStyle(_:)``
    /// + ``hideOuterBorder``
    /// + ``outerBorderWidth(_:)``
    /// + ``outerBorderStyle(_:)``
    /// + ``ignoreConcentricCorners``
    /// + ``followConcentricCorners``
    /// + ``hideSafeAreas``
    /// + ``safeAreasStyle(_:)``
    ///
    /// ### Caption Traits
    /// + ``caption(_:)``
    /// + ``caption(verbatim:)``
    /// + ``alignment(_:)``
    /// + ``innerAlignment``
    /// + ``outerAlignment``
    ///
    /// ### Utility Traits
    /// + ``empty``
    /// + ``drawsCaptionBorder``
    /// + ``clearStyles``
    /// + ``clearStylesExceptOnCenter``
    ///
    nonisolated
    public enum Trait: Sendable {

        /// Applies the associated mutating closure.
        case mutate(@Sendable (inout DebugGeometryModifier.Configuration) -> Void)

        /// Applies the associated modifier.
        case modifier(any Modifier)

        /// Applies the associated traits.
        case traits([Trait])


        func apply(to configuration: inout DebugGeometryModifier.Configuration) {
            switch self {
            case .mutate(let closure):
                closure(&configuration)
            case .modifier(let modifier):
                modifier.update(configuration: &configuration)
            case .traits(let traits):
                for trait in traits {
                    trait.apply(to: &configuration)
                }
            }
        }


        /// A trait that performs no changes.
        public static let empty: Trait = .traits([])


        // MARK: Geometry Properties Traits

        /// Prints the width of the owner view in the debug caption.
        public static let width: Trait = .modifier(GeometryPropertiesModifier(property: .width))

        /// Prints the height of the owner view in the debug caption.
        public static let height: Trait = .modifier(GeometryPropertiesModifier(property: .height))

        /// Prints the global origin coordinate of the owner view in the debug caption.
        public static let origin: Trait = .modifier(GeometryPropertiesModifier(property: .origin))

        /// Prints the safe area insets applied to the owner view in the debug caption.
        public static let safeAreaInsets: Trait = .modifier(GeometryPropertiesModifier(property: .safeAreaInsets))

        /// Prints the safe area insets applied to the owner view in the debug caption.
        ///
        /// Alias of ``safeAreaInsets``.
        public static let safeAreas: Trait = .safeAreaInsets

        /// Prints the concentric corner radii applied to the owner view in the debug caption.
        public static let concentricCornerRadii: Trait = .modifier(GeometryPropertiesModifier(property: .concentricCornerRadii))

        /// Prints the concentric corner radii applied to the owner view in the debug caption.
        ///
        /// Alias of ``concentricCornerRadii``.
        public static let cornerRadii: Trait = .concentricCornerRadii

        /// Prints the width and height of the owner view in the debug caption.
        public static let size: Trait = .modifier(GeometryPropertiesModifier(property: .size))

        /// Prints all supported geometry properties in the debug caption.
        public static let allGeometry: Trait = .modifier(GeometryPropertiesModifier(property: .allGeometry))


        // MARK: Visual Traits

        /// Sets the visibility of the geometry overlay.
        ///
        /// - Parameter isVisible: Indicates if the geometry overlay is visible.
        public static func visible(_ isVisible: Bool) -> Trait {
            .modifier(VisibilityModifier(isVisible: isVisible))
        }

        /// Hides all elements of the geometry overlay.
        public static let hidden: Trait = .modifier(VisibilityModifier(isVisible: false))

        /// Hides the inner and outer borders.
        public static let hideBorders: Trait = .mutate { configuration in
            configuration.innerBorderVisibility = .hidden
            configuration.outerBorderVisibility = .hidden
        }

        /// Sets the inner and outer borders to a width of `1`.
        public static let hairline: Trait = .mutate { configuration in
            configuration.innerBorderWidth = .one
            configuration.outerBorderWidth = .one
        }

        /// Sets the inner and outer borders to the given width.
        ///
        /// The geometry overlay always draws its borders with a minimal width of `1`, even if the
        /// width is set to a lower value through this trait. To hide the borders use ``hideBorders``.
        ///
        /// - Parameter bordersWidth: The width of the inner and outer borders.
        public static func bordersWidth(_ bordersWidth: CGFloat) -> Trait {
            .mutate { configuration in
                configuration.innerBorderWidth = bordersWidth
                configuration.outerBorderWidth = bordersWidth
            }
        }

        /// Hides the inner border.
        public static let hideInnerBorder: Trait = .mutate { configuration in
            configuration.innerBorderVisibility = .hidden
        }

        /// Sets the inner border width.
        ///
        /// The geometry overlay always draws its borders with a minimal width of `1`, even if the
        /// width is set to a lower value through this trait. To hide the inner border use ``hideInnerBorder``.
        ///
        /// - Parameter width: The width of the inner border.
        public static func innerBorderWidth(_ width: CGFloat) -> Trait {
            .mutate { $0.innerBorderWidth = width }
        }

        /// Sets the inner border fill style.
        public static func innerBorderStyle(_ style: some ShapeStyle) -> Trait {
            .mutate { $0.innerBorderStyle = AnyShapeStyle(style) }
        }

        /// Hides the outer border.
        public static let hideOuterBorder: Trait = .mutate { configuration in
            configuration.outerBorderVisibility = .hidden
        }

        /// Sets the outer border width.
        ///
        /// The geometry overlay always draws its borders with a minimal width of `1`, even if the
        /// width is set to a lower value through this trait. To hide the outer border use ``hideOuterBorder``.
        ///
        /// - Parameter width: The width of the outer border.
        public static func outerBorderWidth(_ width: CGFloat) -> Trait {
            .mutate { $0.outerBorderWidth = width }
        }

        /// Sets the outer border style.
        public static func outerBorderStyle(_ style: some ShapeStyle) -> Trait {
            .mutate { $0.outerBorderStyle = AnyShapeStyle(style) }
        }

        /// Forces the inner border to draw as a plain rectangle ignoring concentric rounded corners.
        ///
        /// Concentric corners radii are still displayed normally in the debug caption.
        public static let ignoreConcentricCorners: Trait = .mutate { configuration in
            configuration.innerBorderFollowsConcentricCorners = false
        }

        /// Enables the inner border to follow the concentric rounded corners applied to the owner
        /// view.
        public static let followConcentricCorners: Trait = .mutate { configuration in
            configuration.innerBorderFollowsConcentricCorners = true
        }

        /// Hides the safe area insets rectangles.
        public static let hideSafeAreas: Trait = .mutate { configuration in
            configuration.safeAreasVisibility = .hidden
        }

        /// Sets the fill style of the safe area insets rectangles.
        public static func safeAreasStyle(_ style: some ShapeStyle) -> Trait {
            .mutate { $0.safeAreasStyle = AnyShapeStyle(style) }
        }


        // MARK: Caption Traits

        /// Prints the given localized string in the debug caption.
        /// 
        /// Only one caption is supported, passing this trait more that once will overwrite any
        /// previous captions.
        ///
        /// - Parameter key: Localized string key to display.
        public static func caption(_ key: LocalizedStringKey) -> Trait {
            .modifier(CaptionModifier(source: .localizedKey(key)))
        }

        /// Prints the given verbatim string in the debug caption.
        /// 
        /// Only one caption is supported, passing this trait more that once will overwrite any
        /// previous captions.
        ///
        /// - Parameter string: Verbatim string to display.
        public static func caption(verbatim string: String) -> Trait {
            .modifier(CaptionModifier(source: .verbatim(string)))
        }

        /// Aligns the debug caption to the given floating alignment.
        /// - Parameter alignment: Floating alignment of the debug caption.
        public static func alignment(_ alignment: FloatingAlignment) -> Trait {
            .modifier(CaptionAlignmentModifier(alignment: alignment))
        }

        /// Aligns the debug caption to the default inner floating alignment.
        ///
        /// The default inner alignment is ``FloatingAlignment/innerTopLeading``.
        public static let innerAlignment: Trait = .modifier(CaptionAlignmentModifier(alignment: .innerTopLeading))

        /// Aligns the debug caption to the default outer floating alignment.
        ///
        /// The default outer alignment is ``FloatingAlignment/outerTopLeading``.
        public static let outerAlignment: Trait = .modifier(CaptionAlignmentModifier(alignment: .outerTopLeading))


        // MARK: Utility Traits

        /// Enables drawing a border around the debug caption.
        ///
        /// Used internally for alignment visualization and debugging.
        public static let drawsCaptionBorder: Trait = .modifier(EnableCaptionBorder())

        /// Sets to `clear` the fill style of the safe area inset rectangles, inner and outer
        /// borders.
        ///
        /// This keeps the borders invisible, while still applying the edge spacing for the debug
        /// caption.
        public static let clearStyles: Trait = .mutate { configuration in
            let clear = AnyShapeStyle(.clear)
            configuration.innerBorderStyle = clear
            configuration.outerBorderStyle = clear
            configuration.safeAreasStyle   = clear
        }

        /// Applies the `clearStyles` trait, only for the `center` caption alignment.
        ///
        /// This trait checks the current configuration alignment, and applies the ``clearStyles``
        /// trait if the alignment is ``FloatingAlignment/center``.
        ///
        /// Used internally for alignment visualization and debugging.
        public static let clearStylesExceptOnCenter: Trait = .mutate { configuration in
            if configuration.captionAlignment == .center { return }
            clearStyles.apply(to: &configuration)
        }

    }
}


// MARK: - Modifiers


extension DebugGeometryModifier.Configuration {

    /// Modifier for a `DebugGeometryModifier` configuration.
    ///
    /// Applies an update to a geometry overlay configuration. Used by ``DebugGeometryModifier/Configuration/Trait``
    /// instances as building blocks for a configuration instance.
    nonisolated
    public protocol Modifier: Sendable {
        func update(configuration: inout DebugGeometryModifier.Configuration)
    }

    struct VisibilityModifier: Modifier {
        let isVisible: Bool
        func update(configuration: inout DebugGeometryModifier.Configuration) {
            configuration.isVisible = isVisible
        }
    }

    struct CaptionModifier: Modifier {
        let source: TextSource
        func update(configuration: inout DebugGeometryModifier.Configuration) {
            configuration.captionSource = source
        }
    }

    struct GeometryPropertiesModifier: Modifier {
        let property: GeometryProperties
        func update(configuration: inout DebugGeometryModifier.Configuration) {
            configuration.geometryProperties.formUnion(property)
        }
    }

    struct CaptionAlignmentModifier: Modifier {
        let alignment: FloatingAlignment
        func update(configuration: inout DebugGeometryModifier.Configuration) {
            configuration.captionAlignment = alignment
        }
    }

    struct EnableCaptionBorder: Modifier {
        func update(configuration: inout DebugGeometryModifier.Configuration) {
            configuration.drawsCaptionBorder = true
        }
    }

}
