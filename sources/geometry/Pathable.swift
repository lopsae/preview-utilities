//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


// FIXME: Document.
nonisolated
public protocol Pathable: Sendable {

    // FIXME: Consider if `path` could be a convenience property that calls add(to) with a new path.
    // FIXME: If implemented, Path will likely still override this function with { self }, make sure to test
    // a type erased Path as Pathable, to make sure it does not call the Pathable implementation and cause an infinite loop.
    var path: Path { get }

    // returns self to allow for method chaining.
    @discardableResult
    func add(to container: inout Path) -> Self

}


nonisolated
extension Pathable {

    // FIXME: Document.
    @discardableResult
    public func add(to container: inout Path) -> Self {
        container.addPath(path)
        return self
    }

    @discardableResult
    func stroke(
        in context: GraphicsContext,
        style: some ShapeStyle,
        lineWidth: CGFloat = .one
    ) -> Self {
        context.stroke(path, with: .style(style), lineWidth: lineWidth)
        return self
    }
}


/// Alignment options for drawing strokes.
public enum StrokeAlignment {

    /// Draws the stroke inside its path.
    case inner

    /// Draws the stroke centered on its path.
    case center

    /// Draws the stroke outside its path.
    case outer
}
