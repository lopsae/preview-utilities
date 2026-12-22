//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct TestViewsSnapshots {

    @Test func quinaryGraySquare() {
        Snapshots.assertView("default", colorSchemes: .all) {
            TestViews.quinaryGraySquare()
        }

        Snapshots.assertView("sized") {
            TestViews.quinaryGraySquare(length: 50)
        }
    }


    @Test func quinaryGrayRect() {
        Snapshots.assertView("default", colorSchemes: .all) {
            // FIXME: Test quinaryGrayRect convenience property.
            TestViews.quinaryGrayRect()
        }

        Snapshots.assertView("sized") {
            TestViews.quinaryGrayRect(size: [20, 120])
        }

        Snapshots.assertView("framed") {
            VStack(spacing: 10) {
                TestViews.quinaryGrayRect(.empty)
                TestViews.quinaryGrayRect(.expandingWidth)
                TestViews.quinaryGrayRect(.height(40))
                TestViews.quinaryGrayRect(.height(40), .expandingWidth)
            }
            .frame(width: 160)
            .border(.gray.tertiary, width: 2)
        }
    }


    @Test func graticuleRect() {
        Snapshots.assertView("defaults", spacing: 30) {
            TestViews.GraticuleRect { spacing, frame in
                // Empty.
            }

            TestViews.GraticuleRect { spacing, frame in
                let originRect = CGRect(origin: frame.origin, size: .square(of: spacing))
                Path(originRect)
                .fill(.green.secondary)

                let centerRect = CGSize.square(of: spacing).centered(in: frame)
                Path(centerRect)
                .fill(.green.secondary)

                let endRect = CGRect(origin: frame.maxPoint, size: .square(of: spacing))
                Path(endRect)
                .fill(.green.secondary)
            }
        }
    }

}
