//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@_spi(ItemStacks)
import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct CaptionRectangleSnapshots {

    // FIXME: Test border trait.

    @Test func defaults() {
        let rectSize: CGSize = [150, 60]

        Snapshots.assertView("default", spacing: 10, colorSchemes: .all) {
            CaptionRectangle("Default\nwith _Formatting_", frame: .size(rectSize))
            CaptionRectangle(verbatim: "Verbatim\nwithout _Formatting_, ", frame: .size(rectSize))
        }

        Snapshots.assertView("color", spacing: 10, colorSchemes: .all) {
            CaptionRectangle("Color\nwith _Formatting_", color: .pink, frame: .size(rectSize))
            CaptionRectangle(verbatim: "Verbatim\nwithout _Formatting_", color: .pink, frame: .size(rectSize))
        }

        Snapshots.assertView("styled", spacing: 10, colorSchemes: .all) {
            CaptionRectangle("Styled\nwith _Formatting_", fill: .brown.secondary, stroke: .pink, frame: .size(rectSize))
            CaptionRectangle(verbatim: "Verbatim\nwithout _Formatting_", fill: .brown.secondary, stroke: .pink, frame: .size(rectSize))
        }

        Snapshots.assertView("expanding", spacing: 10) {
            CaptionRectangle("LocalizedKey\nExpanding")
            .frame(size: rectSize)
            CaptionRectangle(verbatim: "Verbatim\nExpanding")
            .frame(size: rectSize)
        }
    }


    @Test func frames() {
        let long: CGFloat = 120
        let short: CGFloat = 40

        Snapshots.assertView("expanding", layout: .hStack) {
            CaptionRectangle("Expanding\nWide", color: .pink)
            .frame(size: [long, short])
            CaptionRectangle("Expanding\nTall", color: .pink, traits: .rotation(.upward))
            .frame(size: [short, long])
        }

        Snapshots.assertView("fixedWidth") {
            CaptionRectangle("Expanding\nHeight", color: .pink, frame: .width(short), traits: .rotation(.upward))
            .frame(squareOf: long)
            .background(.quaternary)
        }

        Snapshots.assertView("fixedHeight") {
            CaptionRectangle("Expanding\nWidth", color: .pink, frame: .height(short))
            .frame(size: .square(of: long))
            .background(.quaternary)
        }
    }


    @Test func alignments() {
        Snapshots.assertView("all") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                // FIXME: Needs verbatim.
                CaptionRectangle("\(alignment.abbreviatedName)", fill: .clear, stroke: stroke, traits: .alignment(alignment))
            }
        }

        Snapshots.assertView("allWithBorders") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                // FIXME: Needs verbatim.
                CaptionRectangle("\(alignment.abbreviatedName)", fill: .clear, stroke: stroke, traits: .alignment(alignment), .drawsCaptionBorder)
            }
        }

        Snapshots.assertView("thickBorder") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                // FIXME: Needs verbatim.
                CaptionRectangle("\(alignment.abbreviatedName)", fill: .clear, stroke: stroke, borderWidth: 4, traits: .alignment(alignment))
            }
        }
    }


    @Test func geometry() {
        let rectSize: CGSize = [120, 40]
        Snapshots.assertView("all", spacing: 10) {
            CaptionRectangle("Caption", color: .pink, frame: .size(rectSize), traits: .size)
            CaptionRectangle("Caption", color: .pink, frame: .size(rectSize), traits: .width)
            CaptionRectangle("Caption", color: .pink, frame: .size(rectSize), traits: .height)
        }
    }

}
