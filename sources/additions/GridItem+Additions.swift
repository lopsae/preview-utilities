//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension GridItem {

    public static func fixed(
        _ length: CGFloat,
        spacing: CGFloat? = nil,
        alignment: Alignment? = nil
    ) -> Self {
        .init(.fixed(length), spacing: spacing, alignment: alignment)
    }

    public static var flexible: Self {
        .init(.flexible())
    }

    public static func adaptive(
        minimum: CGFloat,
        maximum: CGFloat = .infinity,
        spacing: CGFloat? = nil,
        alignment: Alignment? = nil
    ) -> Self {
        .init(
            .adaptive(minimum: minimum, maximum: maximum),
            spacing: spacing,
            alignment: alignment
        )
    }

}
