//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import GeometryAdditions
public import SwiftUI


extension LayoutSubviews {

    @inlinable nonisolated
    func envelopingSize(for proposal: ProposedViewSize) -> CGSize {
        reduce(into: .zero) { size, subview in
            let subviewSize = subview.sizeThatFits(proposal)
            size.envelop(subviewSize)
        }
    }

    @inlinable nonisolated
    func placeAll(
        at position: CGPoint,
        anchor: UnitPoint,
        proposal: ProposedViewSize
    ) {
        for subview in self {
            subview.place(at: position, anchor: anchor, proposal: proposal)
        }
    }

}
