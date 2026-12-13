//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension AnyLayout {

    /// Either `HStackLayout` or `VStackLayout` wrapped in `AnyLayout`.
    ///
    /// - Parameters:
    ///   - axis: The axis of the stack layout.
    ///   - spacing: The distance between adjacent subviews.
    public static func stack(along axis: Axis, spacing: CGFloat? = nil) -> AnyLayout {
        switch axis {
        case .horizontal:
            AnyLayout(HStackLayout(spacing: spacing))
        case .vertical:
            AnyLayout(VStackLayout(spacing: spacing))
        }
    }

}
