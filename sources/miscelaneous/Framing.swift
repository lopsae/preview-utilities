//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI

// FIXME: replace FrameSize, and Framing in tests.
// FIXME: Document.
// FIXME: Publicize inits and accessors.


/// Experimental structure to represent the possible frame constraints.
///
/// See also `FrameSize` in `FilledRectangle`, and `Framing` in Unit Tests parallel implementations.
///
/// One difference is that at `FrameSize` expanding is called `unconstrained` since there it is
/// intended to signify the frame is unconstrained, irrelevant of the content.
///
/// Here it is labeled `expanding` since it is assumed the content will be an expanding rect.
public struct Framing {

    enum Length {
        case fixed(CGFloat)
        case expanding
        case unconstrained

        init(_ value: CGFloat?) {
            self = value.map { .fixed($0) } ?? .unconstrained
        }

        var lengths: (max: CGFloat?, ideal: CGFloat?, min: CGFloat?) {
            switch self {
            case .fixed(let value): (max: value,     ideal: value, min: value)
            case .expanding:        (max: .infinity, ideal: nil,   min: nil)
            case .unconstrained:    (max: nil,       ideal: nil,   min: nil)
            }
        }
    }

    var width: Length
    var height: Length

    init(
        width: Length = .unconstrained,
        height: Length = .unconstrained
    ) {
        self.width  = width
        self.height = height
    }

    init(
        width: CGFloat?,
        height: CGFloat?
    ) {
        self.width  = .init(width)
        self.height = .init(height)
    }

}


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


public protocol FramingProvider {

    var framing: Framing { get }

}


extension Framing: FramingProvider {

    public var framing: Framing { self }

}


extension CGSize: FramingProvider {

    public var framing: Framing {
        .init(width: width, height: height)
    }

}


extension FramingProvider where Self == Framing {

    static func width(_ value: CGFloat) -> Self {
        .init(width: .fixed(value))
    }

    static func height(_ value: CGFloat) -> Self {
        .init(height: .fixed(value))
    }

    // FIXME: Could be replaced with a protocol which size implements. FramingProvider.
    static func size(_ value: CGSize) -> Self {
        .init(width: .fixed(value.width), height: .fixed(value.height))
    }

    static func square(of value: CGFloat) -> Self {
        .size(.square(of: value))
    }

    public static var unconstrained: Self { .init(width: .unconstrained, height: .unconstrained) }
    static var expandingWidth:  Self { .init(width: .expanding, height: .unconstrained) }
    static var expandingHeight: Self { .init(width: .unconstrained, height: .expanding) }
    static var expanding: Self { .init(width: .expanding, height: .expanding) }

}


extension View {

    // FIXME: Add alignment parameter.
    func frame(framing: Framing) -> some View {
        // FIXME: Figure out a better name.
        let widthLengths  = framing.width.lengths
        let heightLengths = framing.height.lengths

        return self.frame(
            minWidth: widthLengths.min,
            idealWidth: widthLengths.ideal,
            maxWidth: widthLengths.max,
            minHeight: heightLengths.min,
            idealHeight: heightLengths.ideal,
            maxHeight: heightLengths.max,
            alignment: .center
        )
    }

}


// MARK: - Previews


// FIXME: Add snapshots based in these previews.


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
