//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// A filled  rectangle framed to a given size.
public struct FilledRectangle<Style: ShapeStyle> : View {

    let fill: Style
    // FIXME: Rename to frame.
    private let size: Framing


    /// Creates a filled rectangle optionally constrained to a given width or height.
    ///
    /// - Parameters:
    ///   - fill: The fill style of the rectangle.
    ///   - width: The width of the rectangle, or `nil` to expand width-wise; defaults to `nil`.
    ///   - height: The height of the rectangle, or `nil` to expand height-wise; defaults to `nil`.
    public init(_ fill: Style, width: CGFloat? = nil, height: CGFloat? = nil) {
        self.fill = fill
        self.size = .init(width: width, height: height)
    }


    
    /// Creates a filled rectangle constrained to the given size.
    ///
    /// - Parameters:
    ///   - fill: The fill style of the rectangle.
    ///   - size: The size of the rectangle.
    public init(_ fill: Style, size: CGSize) {
        self.fill = fill
        self.size = .init(width: size.width, height: size.height)
    }


    @_documentation(visibility: internal)
    public var body: some View {
        Rectangle()
        .fill(fill)
        .frame(framing: size)
    }

}


// MARK: - Previews


#Preview(traits: .spacing(30), .fixedHeader) {
    FilledRectangle(.cyan.gradient, width: 20)
    .frame(height: 100)
    .floatingCaption(alignment: .outerBottom, .size)

    FilledRectangle(.cyan.gradient, height: 20)
    .frame(width: 100)
    .floatingCaption(alignment: .outerBottom, .size)

    FilledRectangle(.cyan.gradient, size: .square(of: 50))
    .floatingCaption(alignment: .outerBottom, .size)
}
