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
struct CaptionedRectangleSnapshots {

    @Test func defaults() {
        let rectSize: CGSize = [150, 60]

        Snapshots.assertView("default", spacing: 10, colorSchemes: .all) {
            CaptionedRectangle("Default\nwith _Formatting_", frame: .size(rectSize))
            CaptionedRectangle(verbatim: "Verbatim\nwithout _Formatting_, ", frame: .size(rectSize))
        }

        Snapshots.assertView("color", spacing: 10, colorSchemes: .all) {
            CaptionedRectangle("Color\nwith _Formatting_", color: .pink, frame: .size(rectSize))
            CaptionedRectangle(verbatim: "Verbatim\nwithout _Formatting_", color: .pink, frame: .size(rectSize))
        }

        Snapshots.assertView("styled", spacing: 10, colorSchemes: .all) {
            CaptionedRectangle("Styled\nwith _Formatting_", fill: .brown.secondary, stroke: .pink, frame: .size(rectSize))
            CaptionedRectangle(verbatim: "Verbatim\nwithout _Formatting_", fill: .brown.secondary, stroke: .pink, frame: .size(rectSize))
        }

        Snapshots.assertView("expanding", spacing: 10) {
            CaptionedRectangle("LocalizedKey\nExpanding")
            .frame(size: rectSize)
            CaptionedRectangle(verbatim: "Verbatim\nExpanding")
            .frame(size: rectSize)
        }
    }


    @Test func frames() {
        Snapshots.assertView("expanding", layout: .hStack) {
            CaptionedRectangle("Expanding\nWide", color: .pink)
            .frame(size: [100, 40])
            CaptionedRectangle("Expanding\nTall", color: .pink, traits: .rotation(.upward))
            .frame(size: [40, 100])
        }

        let long: CGFloat = 160
        let short: CGFloat = 40

        Snapshots.assertView("fixedWidth") {
            CaptionedRectangle("Fixed Width\n(Unconstrained Height)", color: .pink, frame: .width(short), traits: .rotation(.upward))
            .frame(squareOf: long)
            .background(.quaternary)
        }

        Snapshots.assertView("fixedHeight") {
            CaptionedRectangle("Fixed Height\n(Unconstrained Width)", color: .pink, frame: .height(short))
            .frame(size: .square(of: long))
            .background(.quaternary)
        }

        Snapshots.assertView("expandingWidth") {
            VStack(spacing: 10) {
                CaptionedRectangle(
                    "Expanding Width\nFixed Height",
                    color: .pink, frame: .init(width: .expanding, height: .fixed(short)),
                    traits: .rotation(.identity)
                )

                CaptionedRectangle(
                    "Unconstrained Width\nFixed Height",
                    color: .pink, frame: .init(width: .unconstrained, height: .fixed(short)),
                    traits: .rotation(.identity)
                )
            }
            .frame(squareOf: long)
            .background(.quaternary)
        }

        Snapshots.assertView("expandingHeigth") {
            HStack(spacing: 10) {
                CaptionedRectangle(
                    "Expanding Height\nFixed Width",
                    color: .pink, frame: .init(width: .fixed(short), height: .expanding),
                    traits: .rotation(.upward)
                )

                CaptionedRectangle(
                    "Unconstrained Height\nFixed Width",
                    color: .pink, frame: .init(width: .fixed(short), height: .unconstrained),
                    traits: .rotation(.upward)
                )
            }
            .frame(squareOf: long)
            .background(.quaternary)
        }
    }


    @Test func geometry() {
        let rectSize: CGSize = [160, 40]
        Snapshots.assertView("all", spacing: 10) {
            CaptionedRectangle("Caption", color: .pink, frame: .size(rectSize), traits: .displaySize)
            CaptionedRectangle("Caption", color: .pink, frame: .size(rectSize), traits: .displayWidth)
            CaptionedRectangle("Caption", color: .pink, frame: .size(rectSize), traits: .displayHeight)
        }
    }


    @Test func alignments() {
        Snapshots.assertView("all") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                CaptionedRectangle(
                    verbatim: alignment.abbreviatedName,
                    fill: .clear, stroke: stroke,
                    traits: .alignment(alignment)
                )
            }
        }

        Snapshots.assertView("allWithBorders") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                CaptionedRectangle(
                    verbatim: alignment.abbreviatedName,
                    fill: .clear, stroke: stroke,
                    traits: .alignment(alignment), .drawCaptionBorder
                )
            }
        }

        Snapshots.assertView("allWithAlignments") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                CaptionedRectangle(
                    verbatim: alignment.abbreviatedName,
                    fill: .clear, stroke: stroke,
                    traits: .alignment(alignment), .drawAlignmentGuides
                )
            }
        }

        Snapshots.assertView("thickBorder") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let stroke: Color = alignment == .center ? .pink : .clear
                CaptionedRectangle(
                    verbatim: alignment.abbreviatedName,
                    fill: .clear, stroke: stroke,
                    traits: .alignment(alignment), .borderWidth(10), .drawCaptionBorder
                )
            }
        }
    }


    @Test func borderWidth() {
        let rectSize: CGSize = [160, 30]
        Snapshots.assertView("all", spacing: 5) {
            ForEach(hashing: [CGFloat.zero, 1, 2, 4, 8]) { borderWidth in
                CaptionedRectangle(
                    "Border \(borderWidth.description)", color: .pink,
                    frame: .size(rectSize), traits: .borderWidth(borderWidth))
            }
        }
    }


    @Test func rotation() {
        LayoutRotation.allCases.forEach { rotation in
            // "identityAll" & "downwardAll" & "inverseAll" & "upwardsAll"
            Snapshots.assertView(rotation.displayName + "All", size: .square(of: 300)) {
                ZStack {
                    // TODO: ZStack could use an itemStack initializer.
                    ForEach(FloatingAlignment.allCases) { alignment in
                        let stroke: Color = alignment == .center ? .pink : .clear
                        CaptionedRectangle(
                            verbatim: alignment.multilineName,
                            fill: .clear, stroke: stroke,
                            frame: .square(of: 180),
                            traits: .alignment(alignment), .rotation(rotation)
                        )
                    }
                }
            }

            // "identityThick" & "downwardThick" & "inverseThick" & "upwardsThick"
            Snapshots.assertView(rotation.displayName + "Thick", size: .square(of: 300)) {
                ZStack {
                    // TODO: ZStack could use an itemStack initializer.
                    ForEach(FloatingAlignment.allCases) { alignment in
                        let stroke: Color = alignment == .center ? .pink : .clear
                        CaptionedRectangle(
                            verbatim: alignment.multilineName,
                            fill: .clear, stroke: stroke,
                            frame: .square(of: 180),
                            traits: .alignment(alignment), .rotation(rotation),
                            .borderWidth(8)
                        )
                    }
                }
            }
        }
    }

}
