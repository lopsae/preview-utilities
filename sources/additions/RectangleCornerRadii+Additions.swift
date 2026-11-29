//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension RectangleCornerRadii: @retroactive ExpressibleByArrayLiteral {

    /// Creates an instance from a four-element array literal.
    ///
    /// The array elements are used in order for the `topLeading`, `bottomLeading`,
    /// `bottomTrailing` and `topTrailing` edges.
    ///
    /// - Parameter elements: A four-element array literal containing the corner radii values.
    ///
    /// - Note:
    /// The array literal **must** contain four elements; otherwise the call will trigger a
    /// precondition failure.
    @inlinable nonisolated
    public init(arrayLiteral elements: CGFloat...) {
        precondition(
            elements.count == 4,
            "RectangleCornerRadii expressed as an array literal must have exactly 4 elements: \(elements)"
        )
        self.init(
            topLeading:     elements[0],
            bottomLeading:  elements[1],
            bottomTrailing: elements[2],
            topTrailing:    elements[3]
        )
    }


    @inlinable nonisolated
    init(all value: CGFloat) {
        self.init(
            topLeading:     value,
            bottomLeading:  value,
            bottomTrailing: value,
            topTrailing:    value
        )
    }

}


extension RectangleCornerRadii {

    nonisolated
    static let zero: Self = .init(all: .zero)

}
