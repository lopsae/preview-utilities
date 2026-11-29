//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


extension LayoutSubviews {

    nonisolated
    func envelopingSize(for proposal: ProposedViewSize) -> CGSize {
        reduce(into: .zero) { size, subview in
            let subviewSize = subview.sizeThatFits(proposal)
            size.envelop(subviewSize)
        }
    }

}
