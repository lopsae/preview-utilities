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
nonisolated
struct RoundedPositionLayout: Layout {

    /// Length reserved along each dimension to allow a shift of up to half a point in either
    /// direction.
    private static let reservedLength: CGFloat = 1


    /// Proposal for the subviews, reduced by the reserved length on each defined dimension.
    private func contentProposal(_ proposal: ProposedViewSize) -> ProposedViewSize {
        ProposedViewSize(
            width: proposal.width.map { max($0 - Self.reservedLength, .zero) },
            height: proposal.height.map { max($0 - Self.reservedLength, .zero) }
        )
    }


    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let contentProposal = contentProposal(proposal)
        var containerSize: CGSize = .zero
        for subview in subviews {
            let size = subview.sizeThatFits(contentProposal)
            containerSize.envelop(size)
        }
        return containerSize.adding(width: Self.reservedLength, height: Self.reservedLength)
    }


    /// Each subview is centered within `bounds` and then its top leading corner is rounded to the
    /// closest integer position.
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
            let origin = CGPoint(
                x: (bounds.minX + (bounds.width - size.width) / 2).rounded(),
                y: (bounds.minY + (bounds.height - size.height) / 2).rounded()
            )
            subview.place(at: origin, anchor: .topLeading, proposal: contentProposal)
        }
    }

}


// MARK: - Previews


/// Displays the global origin of the modified view, to compare positions with and without the
/// layout.
private struct OriginCaption: ViewModifier {

    @State private var origin: CGPoint = .zero

    func body(content: Content) -> some View {
        content
        .onGeometryChange(for: CGPoint.self) { geometry in
            geometry.frame(in: .global).origin
        } action: { newOrigin in
            origin = newOrigin
        }
        .overlay(alignment: .bottom) {
            Text("x: \(twoFractionals: origin.x), y: \(twoFractionals: origin.y)")
            .font(.caption.monospaced())
            .foregroundStyle(.secondary)
            .fixedSize()
            .alignmentGuide(.bottom) { $0[.top] - 4 }
        }
    }

}


#Preview("Default", traits: .spacing(40), .fixedHeaderFooter) {
    @Previewable @State var offset: CGFloat = 0.3

    Slider.captioned(
        "Offset", value: $offset, in: 0...2,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    VisibleSpacer()

    let text = Text("Rounded Position")
    .font(.title.pointSize(17.3))

    text
    .modifier(OriginCaption())
    .padding([.leading, .top], offset)
    .floatingCaption("Raw", alignment: .outerTrailing, .colorStyle(.mint), .size)

    RoundedPositionLayout {
        text
        .modifier(OriginCaption())
    }
    .padding([.leading, .top], offset)
    .floatingCaption("Layout", alignment: .outerTrailing, .colorStyle(.blue), .size)

    VisibleSpacer()
}


#Preview("Size") {
    RoundedPositionLayout {
        FilledRectangle(.gray.tertiary)
        .floatingCaption("Subview", alignment: .outerBottomTrailing, .colorStyle(.gray), .size)
    }
    .frame(squareOf: 200)
    .floatingCaption("Layout", alignment: .outerTopLeading, .colorStyle(.mint), .size)
}


// MARK: OddRaddi

#Preview("OddRadii", traits: .headerFooter) {
    @Previewable @State var offset: CGFloat = .zero

    Slider.captioned(
        "Offset", value: $offset, in: 0...2,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    FilledRectangle(.orange)
    .debugGeometry(.cornerRadii, .origin)
    .containerShape(RoundedRectangle(cornerRadius: 20))
    .frame(squareOf: 100)
    .padding(.top, offset)
}


// MARK: OddRaddi Fixed

#Preview("OddRadii Fixed", traits: .headerFooter) {
    @Previewable @State var offset: CGFloat = .zero

    Slider.captioned(
        "Offset", value: $offset, in: 0...2,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    RoundedPositionLayout {
        FilledRectangle(.orange)
        .debugGeometry(.cornerRadii, .origin)
        .containerShape(RoundedRectangle(cornerRadius: 20))
        .frame(squareOf: 100)
    }
    .padding(.top, offset)
}
