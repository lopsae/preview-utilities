//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// Representation of frame constraints.
///
/// Encapsulates constrains to apply to a view. Apply with ``SwiftUICore/View/frame(framing:alignment:)``
/// to position a view within an invisible frame withe specified constraints.
nonisolated
public struct Framing: Sendable {

    // Constraints to the width and height lengths of a frame.
    public enum Length: Sendable {
        /// Constrains the length to the associated value.
        case fixed(CGFloat)
        /// Expands the length to use all available space.
        case expanding
        /// Lets the wrapped view to determine the frame length.
        case unconstrained

        /// Creates a `fixed` length with the given value, or `unconstrained`.
        ///
        /// - Parameter value: the `fixed` value of the length; when `nil`, the instance initializes
        ///     to `unconstrained`.
        public init(_ value: CGFloat?) {
            self = value.map { .fixed($0) } ?? .unconstrained
        }

        // A tuple containing the maximum, idea, and minimum frame lengths to apply to the frame
        // modifier.
        var configuration: (max: CGFloat?, ideal: CGFloat?, min: CGFloat?) {
            switch self {
            case .fixed(let value): (max: value,     ideal: value, min: value)
            case .expanding:        (max: .infinity, ideal: nil,   min: nil)
            case .unconstrained:    (max: nil,       ideal: nil,   min: nil)
            }
        }
    }

    /// The width of the frame.
    public var width: Length
    /// The height of the frame.
    public var height: Length

    /// Creates a framing instance with the given width and height lengths.
    ///
    /// - Parameters:
    ///   - width: The width length.
    ///   - height: The height length.
    public init(
        width: Length = .unconstrained,
        height: Length = .unconstrained
    ) {
        self.width  = width
        self.height = height
    }


    /// Creates a framing instance with the given optional fixed values.
    ///
    /// - Parameters:
    ///   - width: The `fixed` width value; or `nil` for `unconstrained.`
    ///   - height: The `fixed` height value; or `nil` for `unconstrained.`
    public init(
        width: CGFloat?,
        height: CGFloat?
    ) {
        self.width  = .init(width)
        self.height = .init(height)
    }


    // MARK: Static Accessors

    /// A framing with `fixed` width and `unconstrained` height.
    ///
    /// - Parameter value: The `fixed` width value.
    public static func width(_ value: CGFloat) -> Self {
        .init(width: .fixed(value))
    }

    /// A framing with `fixed` height and `unconstrained` width.
    ///
    /// - Parameter value: The `fixed` width value.
    public static func height(_ value: CGFloat) -> Self {
        .init(height: .fixed(value))
    }

    /// A framing with the given size set as `fixed` lengths.
    ///
    /// - Parameter value: The size for the `fixed` lengths values.
    public static func size(_ value: CGSize) -> Self {
        .init(width: .fixed(value.width), height: .fixed(value.height))
    }

    /// A framing with the given value set to both `fixed` width and height.
    ///
    /// - Parameter value: The `fixed` width and height value.
    public static func square(of value: CGFloat) -> Self {
        .size(.square(of: value))
    }

    /// A framing with `unconstrained` width and height.
    public static var unconstrained: Self { .init(width: .unconstrained, height: .unconstrained) }

    /// A framing with `expanding` width, and `unconstrained` height.
    static var expandingWidth:  Self { .init(width: .expanding, height: .unconstrained) }

    /// A framing with `expanding` height, and `unconstrained` width.
    static var expandingHeight: Self { .init(width: .unconstrained, height: .expanding) }

    /// A framing with `expanding` width and height.
    static var expanding: Self { .init(width: .expanding, height: .expanding) }

}


// A `FramingProvider` protocol was attempted to allow direct use of `CGSize` as a framing
// parameter. However, when a parameter is an `some FramingProvider`, this ExpressibleByArrayLiteral
// cannot be used, since `some FramingProvider` cannot resolve to this specific initializer of
// `Framing`. Given that, `FramingProvider` was eschewed, and a `CGSize` can be use through
// `.size(_:)`.


extension Framing: ExpressibleByArrayLiteral {

    /// Creates a fixed size framing from a two-element array literal.
    ///
    /// Uses the first element of the array as the _width_ fixed length, and the second as _height_.
    ///
    /// - Parameter elements: A two-element array literal containing the framing fixed lengths.
    ///
    /// - Note:
    /// The array literal **must** contain two elements; otherwise the call will trigger a
    /// precondition failure.
    public init(arrayLiteral elements: CGFloat...) {
        precondition(
            elements.count == 2,
            "Framing expressed as an array literal must have exactly 2 elements: \(elements)"
        )
        self.init(width: .fixed(elements[0]), height: .fixed(elements[1]))
    }

}


extension View {

    /// Positions this view within an invisible frame with the specified framing.
    ///
    /// - Parameters:
    ///   - framing: The framing representing the frame constrains.
    ///   - alignment: The alignment of this view inside the resulting frame.
    /// - Returns: A view with the specified frame constrains.
    public func frame(framing: Framing, alignment: Alignment = .center) -> some View {
        let widthConfig  = framing.width.configuration
        let heightConfig = framing.height.configuration

        return self.frame(
            minWidth:    widthConfig.min,
            idealWidth:  widthConfig.ideal,
            maxWidth:    widthConfig.max,
            minHeight:   heightConfig.min,
            idealHeight: heightConfig.ideal,
            maxHeight:   heightConfig.max,
            alignment:   alignment
        )
    }

}


// MARK: - Previews


#Preview("Default", traits: .spacing(20)) {
    HStack {
        Rectangle()
        .fill(.yellow)
        .frame(framing: .width(40))
        .frame(width: 100, height: 100)
        .floatingCaption("Fixed Width", alignment: .outerBottomTrailing, .colorStyle(.brown))

        Rectangle()
        .fill(.yellow)
        .frame(framing: .height(40))
        .frame(width: 100, height: 100)
        .floatingCaption("Fixed Height", alignment: .outerBottomTrailing, .colorStyle(.brown))

        Rectangle()
        .fill(.yellow)
        .frame(framing: .unconstrained)
        .frame(width: 100, height: 100)
        .floatingCaption("Unconstrained", alignment: .outerBottomTrailing, .colorStyle(.brown))
    }

    HStack {
        Text(Strings.sphinxOfBlackQuartz.capitalized)
        .border(.yellow.secondary)
        .frame(framing: .width(40))
        .frame(width: 100, height: 100)
        .floatingCaption("Fixed Width", alignment: .outerBottomTrailing, .colorStyle(.brown))

        Text(Strings.sphinxOfBlackQuartz.capitalized)
        .border(.yellow.secondary)
        .frame(framing: .height(40))
        .frame(width: 100, height: 100)
        .floatingCaption("Fixed Height", alignment: .outerBottomTrailing, .colorStyle(.brown))

        Text(Strings.sphinxOfBlackQuartz.capitalized)
        .border(.yellow.secondary)
        .frame(framing: .unconstrained)
        .frame(width: 100, height: 100)
        .floatingCaption("Unconstrained", alignment: .outerBottomTrailing, .colorStyle(.brown))
    }

    Text("Sphinx of Black Quartz")
    .border(.yellow.secondary)
    .frame(framing: .expandingWidth)
    .border(.orange)
    .frame(width: 300, height: 100)
    .floatingCaption("Expanding Width", alignment: .outerBottomTrailing, .colorStyle(.brown))

    Text("Sphinx of Black Quartz")
    .border(.yellow.secondary)
    .frame(framing: .expandingHeight)
    .border(.orange)
    .frame(width: 300, height: 100)
    .floatingCaption("Expanding Height", alignment: .outerBottomTrailing, .colorStyle(.brown))

    Text("Sphinx of Black Quartz")
    .border(.yellow.secondary)
    .frame(framing: .expanding)
    .border(.orange)
    .frame(width: 300, height: 100)
    .floatingCaption("Expanding Size", alignment: .outerBottomTrailing, .colorStyle(.brown))
}
