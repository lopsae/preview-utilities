//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


/// Layout that reports the enveloping size of all subviews rounded in the specified axes.
///
/// The subviews are arranged in the same manner as a centered `ZStack`.
///
/// Subviews are proposed the same size received by the layout and placed at their own size,
/// centered within the layout bounds. Only the reported size is rounded, so any fractional
/// remainder becomes space evenly distributed around the subviews.
///
/// Initially implemented to figure out an issue with odd `cornerRadii` reported by the
/// `debugGeometry`  modifier, but this layout did not solved the issue. See the `OddRadii` preview
/// here and in `RoundedPositionLayout`.
nonisolated
private struct CeilingSizeLayout: Layout {

    /// Axes along which the reported size is rounded up.
    ///
    /// `horizontal` rounds the width and `vertical` rounds the height.
    let axes: Axis.Set


    init(_ axes: Axis.Set) {
        self.axes = axes
    }


    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        var size: CGSize = subviews.reduce(into: .zero) { size, subview in
            let subviewSize = subview.sizeThatFits(proposal)
            size.envelop(subviewSize)
        }
        if axes.contains(.horizontal) {
            size.width.round(.up)
        }
        if axes.contains(.vertical) {
            size.height.round(.up)
        }
        return size
    }


    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        for subview in subviews {
            subview.place(at: bounds.centerPoint, anchor: .center, proposal: proposal)
        }
    }

}


extension View {

    /// Wraps the view in a layout that occupies its size rounded up to the next integer along the
    /// given axes.
    fileprivate func ceilingSizeLayout(_ axes: Axis.Set) -> some View {
        CeilingSizeLayout(axes) {
            self
        }
    }

}


// MARK: - Previews


#Preview("Default", traits: .spacing(20), .fixedHeaderFooter) {
    VisibleSpacer()

    let text = Text("Integral Size")

    text
    .floatingCaption("Raw", alignment: .outerTrailing, .colorStyle(.mint), .size)

    text
    .ceilingSizeLayout(.horizontal)
    .floatingCaption("Horizontal", alignment: .outerTrailing, .colorStyle(.mint), .size)

    text
    .ceilingSizeLayout(.vertical)
    .floatingCaption("Vertical", alignment: .outerTrailing, .colorStyle(.mint), .size)

    text
    .ceilingSizeLayout(.all)
    .floatingCaption("Both", alignment: .outerTrailing, .colorStyle(.mint), .size)

    VisibleSpacer()
}


// MARK: OddRaddi

// Does not solve the OddRadii issue, see the _OddRadii_ preview in `RoundedPositionLayout` for a
// working solution.
#Preview("OddRadii") {
    Text("Text")
    .ceilingSizeLayout(.vertical)
    .floatingCaption(alignment: .outerTrailing, .height)

    FilledRectangle(.orange)
    .debugGeometry(.cornerRadii, .origin)
    .containerShape(RoundedRectangle(cornerRadius: 20))
    .frame(squareOf: 100)
}
