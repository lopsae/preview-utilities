//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct PathableSnapshots {

    @Test func paths() {
        Snapshots.assertView("addPathable", colorSchemes: .all) {
            PathShape { rect, path in
                path.addPathable(Path(rect: .init(origin: [30, 30], size: [60, 60])))
                path.addPathable(Path(ellipseIn: .init(origin: [110, 30], size: [60, 60])))
                path.addPathable(Path(roundedRect: .init(origin: [30, 110], size: [60, 60]), cornerRadius: 8))
                path.addPathable(Path(roundedRect: .init(origin: [110, 110], size: [60, 60]), cornerRadius: 16))
            }
            .stroke(.primary, style: .solid(2))
        }

        Snapshots.assertView("addTo", colorSchemes: .all) {
            PathShape { rect, path in
                Path(rect: .init(origin: [30, 30], size: [60, 60]))
                .add(to: &path)
                Path(ellipseIn: .init(origin: [110, 30], size: [60, 60]))
                .add(to: &path)
                Path(roundedRect: .init(origin: [30, 110], size: [60, 60]), cornerRadius: 8)
                .add(to: &path)
                Path(roundedRect: .init(origin: [110, 110], size: [60, 60]), cornerRadius: 16)
                .add(to: &path)
            }
            .stroke(.primary, style: .solid(2))
        }
    }

}
