//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// A type that produces a `Path`.
///
/// A type implementing this protocol can produce a path to be consumed, or can directly modify
/// a given path through regular path operations.
///
/// Implementers must implement the ``path`` property. The default implementation for ``add(to:)``
/// appends ``path`` to the given path. Provide a custom implementation of ``add(to:)`` if the
/// instance is intended to modify a path directly.
nonisolated
public protocol Pathable: Sendable {

    /// The produced path.
    var path: Path { get }

    /// Modifies the given path with the operations of this instance.
    ///
    /// Returns `self` to allow for method chaining.
    ///
    /// - Parameter container: The path to modify.
    /// - Returns: `self`, to allow for method chaining.
    @discardableResult
    func add(to container: inout Path) -> Self

}


nonisolated
extension Pathable {

    // FIXME: Check where this comment appears in documentation, since the function exists in the protocol.
    /// Default implementation to modify the given path with the operations of this instance.
    ///
    /// This function appends the produced path to the given path instance.
    ///
    /// Provide a custom implementation if the instance is intended to modify a path directly.
    ///
    /// - Parameter container: The path to modify.
    /// - Returns: `self`, to allow for method chaining.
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
