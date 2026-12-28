//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// A shape that draws a path produced through a closure.
///
/// The view expands to the available space, and the closure receives the view bounds where the
/// path will be drawn.
nonisolated
public struct PathShape: Shape {

    /// Closure that receives the shape rect, and returns the path to draw.
    public typealias PathProvider = @Sendable (_ rect: CGRect) -> Path

    /// Closure that receives the shape rect and a mutable empty path that will be drawn.
    public typealias PathMutator = @Sendable (_ rect: CGRect, _ path: inout Path) -> Void

    let pathProvider: PathProvider


    /// Creates a shape that draws the path provided by the given closure.
    ///
    /// - Parameter pathProvider: A closure that receives the shape bounds, and returns the path to
    ///   draw.
    public init(pathProvider: @escaping PathProvider) {
        self.pathProvider = pathProvider
    }


    /// Creates a shape that draws the path passed to the given closure.
    ///
    /// - Parameter pathMutator: A closure that receives the shape bounds and a mutable empty path
    ///   that will be drawn.
    public init(pathMutator: @escaping PathMutator) {
        self.pathProvider = { rect in
            var path = Path()
            pathMutator(rect, &path)
            return path
        }
    }


    @_documentation(visibility: internal)
    public func path(in rect: CGRect) -> Path { pathProvider(rect) }

}


// MARK: - View overlayPath


extension View {

    // FIXME: Document.

    /// Layers in front of this view a path produced through a closure, draw with the given styles.
    ///
    /// The closure receives the bounds where the path will be drawn.
    ///
    /// - Parameters:
    ///   - fill: The fill shape style for the path; defaults to `Color.clear`.
    ///   - stroke: The stroke shape style for the path; defaults to `Color.clear`.
    ///   - strokeStyle: The stroke style for the path; defaults to the default stroke path.
    ///   - pathMutator: A closure that receives the view bounds and a mutable empty path that will
    ///       be drawn.
    public func overlayPath<FillShapeStyle, StrokeShapeStyle>(
        fill: FillShapeStyle = .clear,
        stroke: StrokeShapeStyle = .clear,
        strokeStyle: StrokeStyle = .init(),
        pathMutator: @escaping PathShape.PathMutator
    ) -> some View
    where
        FillShapeStyle: ShapeStyle,
        StrokeShapeStyle: ShapeStyle
    {
        self.overlay {
            PathShape(pathMutator: pathMutator)
            .fill(fill)
            .stroke(stroke, style: strokeStyle)
        }
    }

}


// MARK: - Previews


#Preview("Default", traits: .paddingSpacing) {
    PathShape { rect in
        Paths.arrow(tip: rect.centerPoint, towards: .trailing, size: .square(of: 40))
    }
    .stroke(.orange, lineWidth: 2)
    .frame(squareOf: 100)
    .floatingCaption("Path Provider", alignment: .outerBottomTrailing, .colorStyle(.yellow))

    DashedDivider()

    PathShape { rect, path in
        path.addRect(CGSize.square(of: 40).centered(in: rect))
    }
    .stroke(.orange, lineWidth: 2)
    .frame(squareOf: 100)
    .floatingCaption("Path Mutator", alignment: .outerBottomTrailing, .colorStyle(.yellow))

    DashedDivider()

    FilledRectangle(.gray.gradient.quinary, size: .square(of: 100))
    .overlayPath(
        stroke: .orange,
        strokeStyle: .dashed(width: 2, dashRatio: 5, spaceRatio: 4)
    ) { rect, path in
        Paths.arrow(tip: rect.centerPoint, towards: .leading, size: .square(of: 40))
        .add(to: &path)
    }
    .floatingCaption("overlayPath", alignment: .outerBottomTrailing, .colorStyle(.yellow))
}
