//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension StrokeStyle {

    /// Creates a solid stroke style.
    ///
    /// - Parameters:
    ///   - width: The width of the stroke.
    ///   - cap: The endpoint style.
    ///   - join: The join type.
    ///   - miterLimit: The threshold used to determine whether to use a bevel instead of a miter at
    ///       a join.
    /// - Returns: A solid stroke style with the given configuration.
    public static func solid(
        _ width: CGFloat = .one,
        cap: CGLineCap = .butt,
        join: CGLineJoin = .miter,
        miterLimit: CGFloat = 10
    ) -> Self {
        .init(lineWidth: width, lineCap: cap, lineJoin: join, miterLimit: miterLimit)
    }


    /// Solid stroke style with the default configuration.
    public static var solid: Self { .solid() }


    /// Default dashed stroke style used by `DashedDivider`.
    /// 
    /// Creates a dashed stroke based on the line width: 5 measures of dash followed by 6 measures
    /// of space. With a round cap this results visually in a 6 measure dash with 5 measures of
    /// space.
    ///
    /// - Parameters:
    ///   - width: The line width of the stroke style.
    ///   - cap: The endpoint style; defaults to `round`.
    /// - Returns: A `DashedDivider` stroke style.
    public static func dividerDash(width: CGFloat = 1, cap: CGLineCap = .round) -> Self {
        .dashed(width: width, dash: 5, space: 6, cap: cap)
    }


    /// Creates a dashed stroke style with dash and space lengths proportional to the line width.
    ///
    /// The dash and space length are measured multiples of line-widths. E.g. With a `width` of 5, a
    /// `dash` of 4 results on a dash length of 20 (`5 * 4`).
    ///
    /// With a `butt` line cap, the dash and space will measure the expected lengths; with a
    /// `round` or `square` line caps the dash will measure `dash+1`, and the space will measure
    /// `space-1`.
    ///
    /// ```
    /// // Dashed stroke with a 70 point dash, and 30 point space.
    /// StrokeStyle.dashed(width: 10, length: 7, space: 3, cap: .butt)
    ///
    /// // Dashed stroke with a 80 point dash, and 20 point space.
    /// StrokeStyle.dashed(width: 10, length: 7, space: 3, cap: .round)
    /// ```
    ///
    /// - Parameters:
    ///   - width: The line width of the stroke style, and the unit of measure for dash and space
    ///       length.
    ///   - dash: The length of the dash, in line-widths.
    ///   - space: The length of the space, in line-widths
    ///   - cap: The endpoint style.
    /// - Returns: A dashed stroke style with the given measures.
    // FIXME: Rename to proportionalDash?
    public static func dashed(
        width: CGFloat = .one,
        dash: CGFloat,
        space: CGFloat,
        cap: CGLineCap = .butt
    ) -> Self {
        .init(
            lineWidth: width, lineCap: cap, lineJoin: .round,
            dash: [width * dash, width * space], dashPhase: .zero
        )
    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: Previews


#Preview("Default", traits: .paddingSpacing, .fixedHeader, PreviewContent.layout) {
    let dashLengths: [(dash: CGFloat, space: CGFloat)] = [
        (2, 4),
        (4, 4)
    ]
    ForEach(dashLengths.indexed(), id: \.index) { index, lengths in
        ForEach(hashing: CGLineCap.allCases) { lineCap in
            let strokeStyle: StrokeStyle = .dashed(
                width: 4, dash: lengths.dash, space: lengths.space, cap: lineCap
            )
            AxialLine(
                .horizontal, style: .red.secondary,
                strokeStyle: strokeStyle
            )
        }

        let lineWidth: CGFloat = 20
        VStack(items: CGLineCap.allCases) { lineCap in
            let strokeStyle: StrokeStyle = .dashed(
                width: lineWidth, dash: lengths.dash, space: lengths.space, cap: lineCap
            )
            AxialLine(.horizontal, style: .red.secondary, strokeStyle: strokeStyle)
        }
        .edgeGraticule(insetSpacing: lineWidth, insetCount: .zero, .inset(.leading, count: 20))
    }

}


#Preview("DividerDash", traits: .paddingSpacing, .fixedHeader, PreviewContent.layout) {
    ForEach(hashing: CGLineCap.allCases) { lineCap in
        AxialLine(
            .horizontal, style: .red.secondary,
            strokeStyle: .dividerDash(cap: lineCap)
        )
    }

    ForEach(hashing: CGLineCap.allCases) { lineCap in
        AxialLine(
            .horizontal, style: .red.secondary,
            strokeStyle: .dividerDash(width: 4, cap: lineCap)
        )
    }

    let lineWidth: CGFloat = 20
    VStack(items: CGLineCap.allCases) { lineCap in
        let strokeStyle: StrokeStyle = .dividerDash(width: lineWidth, cap: lineCap)
        AxialLine(.horizontal, style: .red.secondary, strokeStyle: strokeStyle)
    }
    .edgeGraticule(insetSpacing: lineWidth, insetCount: .zero, .inset(.leading, count: 20))
}
