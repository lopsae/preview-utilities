//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@testable import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct FramingSnapshots {

    @Test func expandingContent() {
        Snapshots.assertView("fixedWidth") {
            TestViews.quinaryGraySquare
            .overlay {
                Rectangle()
                .fill(.yellow)
                .frame(framing: .width(40))
            }
        }

        Snapshots.assertView("fixedHeight") {
            TestViews.quinaryGraySquare
            .overlay {
                Rectangle()
                .fill(.yellow)
                .frame(framing: .height(40))
            }
        }

        Snapshots.assertView("fixedBoth") {
            TestViews.quinaryGraySquare
            .overlay {
                Rectangle()
                .fill(.yellow)
                .frame(framing: .square(of: 40))
            }
        }

        Snapshots.assertView("unconstrained") {
            TestViews.quinaryGraySquare
            .border(.gray, width: 4)
            .overlay {
                Rectangle()
                .fill(.yellow.secondary)
                .frame(framing: .unconstrained)
            }
        }
    }

    @Test func flexibleContent() {
        let string = "Sphinx of Black Quartz, Judge my Vow."
        Snapshots.assertView("fixedWidth") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .border(.brown.secondary, width: 2)
                .frame(framing: .width(80))
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("fixedHeight") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .border(.brown.secondary, width: 2)
                .frame(framing: .height(80))
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("fixedBoth") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .border(.brown.secondary, width: 2)
                .frame(framing: .square(of: 80))
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("unconstrained") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .border(.brown.secondary, width: 2)
                .frame(framing: .unconstrained)
                .border(.yellow.secondary, width: 4)
            }
        }
    }

    @Test func fixedContent() {
        let string = "Sphinx"
        Snapshots.assertView("fixedWidth") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .width(80))
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("fixedHeight") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .height(80))
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("fixedBoth") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .square(of: 80))
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("expandingWidth") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .expandingWidth)
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("expandingHeight") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .expandingHeight)
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("expanding") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .expanding)
                .border(.yellow.secondary, width: 4)
            }
        }

        Snapshots.assertView("unconstrained") {
            TestViews.quinaryGraySquare
            .overlay {
                Text(string)
                .fixedSize()
                .border(.brown.secondary, width: 2)
                .frame(framing: .unconstrained)
                .border(.yellow.secondary, width: 4)
            }
        }
    }

    @Test func alignment() {
        Snapshots.assertView("alignments") {
            TestViews.quinaryGraySquare
            .overlay {
                FilledRectangle(.yellow, size: .square(of: 30))
                .frame(framing: .expanding, alignment: .top)
                FilledRectangle(.orange, size: .square(of: 30))
                .frame(framing: .expanding, alignment: .bottomLeading)
                FilledRectangle(.mint, size: .square(of: 30))
                .frame(framing: .expanding, alignment: .bottomTrailing)
            }
        }
    }

}
