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
nonisolated
struct CeilingSizeLayout: Layout {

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
    func ceilingSizeLayout(_ axes: Axis.Set) -> some View {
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

    CeilingSizeLayout(.horizontal) {
        text
    }.floatingCaption("Horizontal", alignment: .outerTrailing, .colorStyle(.mint), .size)

    CeilingSizeLayout(.vertical) {
        text
    }.floatingCaption("Vertical", alignment: .outerTrailing, .colorStyle(.mint), .size)

    CeilingSizeLayout(.all) {
        text
    }.floatingCaption("Both", alignment: .outerTrailing, .colorStyle(.mint), .size)

    VisibleSpacer()
}
