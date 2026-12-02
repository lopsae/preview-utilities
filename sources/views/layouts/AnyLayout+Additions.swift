//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


extension AnyLayout {

    static func stack(along axis: Axis, spacing: CGFloat? = nil) -> AnyLayout {
        switch axis {
        case .horizontal:
            AnyLayout(HStackLayout(spacing: spacing))
        case .vertical:
            AnyLayout(VStackLayout(spacing: spacing))
        }
    }

}
