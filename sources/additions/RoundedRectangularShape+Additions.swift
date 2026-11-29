//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


// FIXME: Add docs.

extension RoundedRectangularShape where Self == UnevenRoundedRectangle {

    public static var zeroCornerRect: Self { .zero }

    public static func roundedRect(radius: CGFloat) -> Self { .init(radius: radius) }

    public static func roundedRect(even: CGFloat, odd: CGFloat) -> Self {
        .init(even: even, odd: odd)
    }

    public static func roundedRect(leading: CGFloat, trailing: CGFloat) -> Self {
        .init(leading: leading, trailing: trailing)
    }

    public static func roundedRect(radii: RectangleCornerRadii) -> Self {
        .init(cornerRadii: radii)
    }

}
