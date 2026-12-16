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

    @Test func anyPathable() {
        let pathables: [any Pathable] = [
            Path(rect: .init(origin: [30, 30], size: [60, 60])),
            [CGPoint(x: 140, y: 30), [110, 90], [170, 90], [140, 30]],
            Segment(start: [30, 110], end: [90, 170]),
            Segment(start: [30, 170], end: [90, 110])
        ]

        Snapshots.assertView("addPathable") {
            PathShape { rect, path in
                for pathable in pathables {
                    path.addPathable(pathable)
                }
            }
            .stroke(.primary, style: .solid(2))
        }

        Snapshots.assertView("addTo") {
            PathShape { rect, path in
                let pathables: [any Pathable] = [
                    Path(rect: .init(origin: [30, 30], size: [60, 60])),
                    [CGPoint(x: 140, y: 30), [110, 90], [170, 90], [140, 30]],
                    Segment(start: [30, 110], end: [90, 170]),
                    Segment(start: [30, 170], end: [90, 110])
                ]

                for pathable in pathables {
                    pathable.add(to: &path)
                }
            }
            .stroke(.primary, style: .solid(2))
        }
    }

}
