//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension RoundedRectangularShape where Self == UnevenRoundedRectangle {

    /// A rounded corner rectangular shape with zero radii for all corners.
    public static var zeroCornerRect: Self { .zero }


    /// A rounded corner rectangular shape with the same radius for all corners.
    ///
    /// - Parameter radius: The radius for all corners.s
    public static func roundedRect(radius: CGFloat) -> Self { .init(radius: radius) }


    /// A rounded corner rectangular shape with the given leading and trailing corner radii.
    ///
    /// - Parameters:
    ///   - leading: The leading corners radii.
    ///   - trailing: The trailing corners radii.s
    public static func roundedRect(leading: CGFloat, trailing: CGFloat) -> Self {
        .init(leading: leading, trailing: trailing)
    }


    /// A rounded corner rectangular shape with the given top and bottom corner radii.
    ///
    /// - Parameters:
    ///   - top: The top corners radii.
    ///   - bottom: The bottom corners radii.s
    public static func roundedRect(top: CGFloat, bottom: CGFloat) -> Self {
        .init(top: top, bottom: bottom)
    }


    /// A rounded corner rectangular shape with alternating corner radii.
    ///
    /// - Parameters:
    ///   - even: The top-leading and bottom-trailing corners radii.
    ///   - odd: The bottom-leading and top-trailing corners radii.
    public static func roundedRect(even: CGFloat, odd: CGFloat) -> Self {
        .init(even: even, odd: odd)
    }


    /// A rounded corner rectangular shape with the given corner radii values.
    ///
    /// - Parameter radii: The corner radii values.
    public static func roundedRect(radii: RectangleCornerRadii) -> Self {
        .init(cornerRadii: radii)
    }

}
