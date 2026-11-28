//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


/// Layout that places the top leading corner of each subview at the closest integer position.
///
/// Each subview is centered within the layout bounds, and its top leading corner is then rounded
/// to the closest integer coordinate, shifting the subview by at most half a point along each
/// dimension. Subviews keep their own size, only their position is adjusted.
///
/// The layout reserves one point in each dimension over the enveloping size of all subviews, to
/// allow for the position rounding. Subviews are proposed a size reduced by that reserved length.
/// The content is affected in a manner similar to a padding of `0.5` on all edges.
nonisolated
struct RoundedPositionLayout: Layout {

    /// Length reserved along each dimension to allow a shift of up to half a point in either
    /// direction.
    private static let reservedLength: CGFloat = .one


    /// Proposal for the subviews, reduced by the reserved length.
    private func contentProposal(_ proposal: ProposedViewSize) -> ProposedViewSize {
        proposal.mappingComponents { length in
            let adjusted = length - Self.reservedLength
            return adjusted.clamped(to: .zero...)
        }
    }


    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let contentProposal = contentProposal(proposal)
        let envelopingSize = subviews.envelopingSize(for: contentProposal)
        return envelopingSize.adding(width: Self.reservedLength, height: Self.reservedLength)
    }


    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        // Using `bounds` instead of `proposal` keeps placement consistent with the size reported
        // by `sizeThatFits`, and avoids handling undefined or infinite proposal dimensions.
        let contentProposal = contentProposal(ProposedViewSize(bounds.size))

        for subview in subviews {
            let size = subview.sizeThatFits(contentProposal)
            let centeredRect = bounds.center(size: size)
            let origin = centeredRect.minPoint.rounded()
            subview.place(at: origin, anchor: .topLeading, proposal: contentProposal)
        }
    }

}


// MARK: - Previews


#Preview("Default", traits: .paddingSpacing, .fixedHeaderFooter) {
    @Previewable @State var offset: CGFloat = 2.5

    Slider.captioned(
        "Offset", value: $offset, in: 0...5,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    VisibleSpacer()

    let testText = Text("Testing\nPosition")
    .font(.title)
    .debugGeometry(
        .origin, .alignment(.outerBottomTrailing),
        .hideOuterBorder, .innerBorderWidth(2),
        .innerBorderStyle(.mint.secondary)
    )

    testText
    .padding(.top, offset)
    .padding(.leading, offset*2)
    .expandingWidthFrame(height: 150)
    .background {
        Rectangle()
        .stroke(.gray.tertiary, style: .dividerDash())
        .floatingCaption("Normal", alignment: .topTrailing, .captionStyle(.gray))

    }

    RoundedPositionLayout { testText }
    .padding(.top, offset)
    .padding(.leading, offset*2)
    .expandingWidthFrame(height: 150)
    .background {
        Rectangle()
        .stroke(.gray.tertiary, style: .dividerDash())
        .floatingCaption("Layout", alignment: .topTrailing, .captionStyle(.mint))
    }


    VisibleSpacer()
}


#Preview("Sizes", traits: .spacing(100)) {
    RoundedPositionLayout {
        FilledRectangle(.gray.tertiary)
        .floatingCaption("Expanding Subview", alignment: .outerBottomTrailing, .colorStyle(.gray), .size)
    }
    .frame(squareOf: 100)
    .floatingCaption("Fixed Layout", alignment: .outerTopLeading, .colorStyle(.mint), .size)


    RoundedPositionLayout {
        FilledRectangle(.gray.tertiary, size: .square(of: 100))
        .floatingCaption("Fixed Subview", alignment: .outerBottomTrailing, .colorStyle(.gray), .size)
    }
    .floatingCaption("Unconstrained Layout", alignment: .outerTopLeading, .colorStyle(.mint), .size)
}


// MARK: OddRaddi

#Preview("OddRadii", traits: .paddingSpacing, .headerFooter) {
    @Previewable @State var offset: CGFloat = 2.5

    PreviewCaption("""
        `RoundedPositionLayout` was initially implemented to figure out odd `cornerRadii` reported
        by `debugGeometry`.
        """)
    .paragraph("""
        SwiftUI seems to make adjustments to `cornerRadii` the view is placed in fractional
        positions. With the rounded position, `cornerRadii` always reports the exact container
        values.
        """)

    Slider.captioned(
        "Offset", value: $offset, in: 0...5,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    let containedView = FilledRectangle(.orange.tertiary)
    .debugGeometry(.cornerRadii, .origin)
    .containerShape(RoundedRectangle(cornerRadius: 20))
    .frame(squareOf: 100)

    containedView
    .padding(.top, offset)
    .expandingWidthFrame(height: 140)
    .background {
        Rectangle()
        .stroke(.gray.tertiary, style: .dividerDash())
        .floatingCaption("Normal", alignment: .bottomTrailing, .captionStyle(.gray))
    }

    RoundedPositionLayout { containedView }
    .padding(.top, offset)
    .expandingWidthFrame(height: 140)
    .background {
        Rectangle()
        .stroke(.gray.tertiary, style: .dividerDash())
        .floatingCaption("RoundedPositionLayout", alignment: .bottomTrailing, .captionStyle(.mint))
    }

}


// MARK: - Experimental


private extension LayoutSubviews {

    nonisolated
    func envelopingSize(for proposal: ProposedViewSize) -> CGSize {
        reduce(into: .zero) { size, subview in
            let subviewSize = subview.sizeThatFits(proposal)
            size.envelop(subviewSize)
        }
    }

}


private extension ProposedViewSize {

    nonisolated
    func mappingComponents<E>(
        _ transform: (CGFloat) throws(E) -> CGFloat
    )  throws(E) -> Self
    where E: Error {
        .init(
            width: try width.map(transform),
            height: try height.map(transform)
        )
    }

}


// FIXME: Move to GeometryAdditions.
extension CGPoint {

    nonisolated
    func rounded(_ rule: FloatingPointRoundingRule = .toNearestOrAwayFromZero) -> Self {
        .init(x: x.rounded(rule), y: y.rounded(rule))
    }

}
