//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


//@_spi(ItemStacks)
import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct TransposedLayoutSnapshots {

    // FIXME: Snapshot multiple views.

    @Test func layout() {
        Snapshots.assertView("default", colorSchemes: .all) {
            TransposedLayout {
                Text("Sphinx of Black Quartz")
            }
            .border(.yellow.secondary, width: 2)
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }
    }

}
