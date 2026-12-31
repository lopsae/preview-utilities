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
struct FloatingCaptionModifierSnapshots {

    @Test func defaults() {
        let rectSize: CGSize = [120, 40]
        Snapshots.assertView("default", spacing: 10, colorSchemes: .all) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Floating Caption")
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("_Formatted_ `Caption`")
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(verbatim: "_Verbatim_ Caption")
        }

        Snapshots.assertView("noCaptions", spacing: 10, colorSchemes: .all) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption()
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(traits: .size)
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(traits: .captionStyle(.orange), .borderStyle(.teal))
        }

        Snapshots.assertView("styles", spacing: 10, colorSchemes: .all) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Styled Border", traits: .borderStyle(.teal))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Styled Caption", traits: .captionStyle(.orange))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Styled Both", traits: .captionStyle(.orange), .borderStyle(.teal))
        }

        Snapshots.assertView("color", spacing: 10, colorSchemes: .all) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Color Param", color: .teal)
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Color Trait", traits: .colorStyle(.orange))
        }
    }


    @Test func alignments() {
        Snapshots.assertView("all") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .floatingCaption(verbatim: alignment.abbreviatedName, alignment: alignment)
            }
        }

        Snapshots.assertView("defaultBorder") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let borderStyle: AnyShapeStyle = .if(alignment == .bottomTrailing, then: .teal, else: .clear)
                ClearRectangle()
                .floatingCaption(
                    verbatim: alignment.abbreviatedName,
                    alignment: alignment,
                    traits: .borderStyle(borderStyle)
                )
            }
        }

        Snapshots.assertView("hairlineBorder") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let borderStyle: AnyShapeStyle = .if(alignment == .bottomTrailing, then: .teal, else: .clear)
                ClearRectangle()
                .floatingCaption(
                    verbatim: alignment.abbreviatedName,
                    alignment: alignment,
                    traits: .borderStyle(borderStyle),
                    .borderWidth(1)
                )
            }
        }

        Snapshots.assertView("thickBorder") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                let borderStyle: AnyShapeStyle = .if(alignment == .bottomTrailing, then: .teal, else: .clear)
                ClearRectangle()
                .floatingCaption(
                    verbatim: alignment.abbreviatedName,
                    alignment: alignment,
                    traits: .borderStyle(borderStyle),
                    .borderWidth(10)
                )
            }
        }
    }


    @Test func rotation() {
        LayoutRotation.allCases.forEach { rotation in
            // "identityAll" & "downwardAll" & "inverseAll" & "upwardsAll"
            Snapshots.assertView(rotation.displayName + "All", size: .square(of: 300)) {
                ZStack(hashing: FloatingAlignment.allCases) { alignment in
                    let fill: AnyShapeStyle = .if(alignment == .center, then: .gray.tertiary, else: .clear)
                    let border: Color = alignment == .center ? .teal : .clear
                    RoundedRectangle(cornerRadius: 30)
                    .fill(fill)
                    .frame(squareOf: 180)
                    .floatingCaption(
                        verbatim: alignment.multilineName, alignment: alignment,
                        traits: .rotation(rotation), .borderStyle(border)
                    )
                }
            }

            // "identityThick" & "downwardThick" & "inverseThick" & "upwardsThick"
            Snapshots.assertView(rotation.displayName + "Thick", size: .square(of: 300)) {
                ZStack(hashing: FloatingAlignment.allCases) { alignment in
                    let fill: AnyShapeStyle = .if(alignment == .center, then: .gray.tertiary, else: .clear)
                    let border: Color = alignment == .center ? .teal : .clear
                    RoundedRectangle(cornerRadius: 30)
                    .fill(fill)
                    .frame(squareOf: 180)
                    .floatingCaption(
                        verbatim: alignment.multilineName, alignment: alignment,
                        traits: .rotation(rotation), .borderStyle(border), .borderWidth(8)
                    )
                }
            }
        }
    }


    @Test func padding() {
        Snapshots.assertView("default") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .floatingCaption(
                    verbatim: alignment.abbreviatedName,
                    alignment: alignment,
                    // TODO: actually sets the padding to default padding. In the future default
                    // padding should be a fixed value: 2.
                    traits: .padding(nil)
                )
            }
        }

        Snapshots.assertView("zero") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .floatingCaption(
                    verbatim: alignment.abbreviatedName,
                    alignment: alignment,
                    traits: .padding(.zero)
                )
            }
        }

        Snapshots.assertView("thick") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .floatingCaption(
                    verbatim: alignment.abbreviatedName,
                    alignment: alignment,
                    traits: .padding(10)
                )
            }
        }
    }


    @Test func geometry() {
        let rectSize: CGSize = [120, 40]
        let traits: [FloatingCaptionModifier.Trait] = [.size, .width, .height]
        Snapshots.assertView("all") {
            VStack(traits.enumerated(), id: \.offset, spacing: 10) { offset, trait in
                TestViews.quinaryGrayRect(size: rectSize)
                .floatingCaption("Caption", traits: trait)
            }
        }

        Snapshots.assertView("withAlignment") {
            VStack(traits.enumerated(), id: \.offset, spacing: 10) { offset, trait in
                TestViews.quinaryGrayRect(size: rectSize)
                .floatingCaption("Caption", alignment: .leading, traits: trait)
            }
        }

        Snapshots.assertView("withColor") {
            VStack(traits.enumerated(), id: \.offset, spacing: 10) { offset, trait in
                TestViews.quinaryGrayRect(size: rectSize)
                .floatingCaption("Caption", color: .teal, traits: trait)
            }
        }
    }


    @Test func smallSizes() {
        Snapshots.assertView("zero", spacing: 10) {
            TestViews.quinaryGraySquare(length: .zero)
            .floatingCaption()
            .padding(10)
            .border(.gray.quinary)

            TestViews.quinaryGraySquare(length: .zero)
            .floatingCaption("Caption")
            .padding(10)
            .border(.gray.quinary)

            TestViews.quinaryGraySquare(length: .zero)
            .floatingCaption("Caption", alignment: .leading)
            .padding(10)
            .border(.gray.quinary)

            TestViews.quinaryGraySquare(length: .zero)
            .floatingCaption("Caption", alignment: .leading, color: .teal)
            .padding(10)
            .border(.gray.quinary)
        }

        // BUG: At small sizes, the border disappears. May need special treatment like DebugGeometry.
        Snapshots.assertView("square") {
            VStack(items: [CGFloat(0.5), 1, 2, 4], spacing: 10) { length in
                TestViews.quinaryGraySquare(length: length)
                .floatingCaption("Caption", alignment: .outerTrailing, color: .teal)
            }
        }

        Snapshots.assertView("wide", size: [200, 250], layout: .vStack, spacing: 30) {
            ForEach(hashing: [.zero, 0.5, 1, 2, 4, 8]) { height in
                TestViews.quinaryGrayRect(size: [120, height])
                .floatingCaption(
                    alignment: .outerBottomTrailing,
                    traits: .borderStyle(.teal), .height
                )
            }
        }

        Snapshots.assertView("tall", size: [250, 200], layout: .hStack, spacing: 30) {
            ForEach(hashing: [.zero, 0.5, 1, 2, 4, 8]) { width in
                TestViews.quinaryGrayRect(size: [width, 120])
                .floatingCaption(
                    alignment: .outerTrailingTop,
                    traits: .borderStyle(.teal), .width,
                    .rotation(.upward)
                )
            }
        }
    }


    @Test func alignmentOverride() {
        let rectSize: CGSize = [120, 40]
        Snapshots.assertView("default", spacing: 10) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("LocalizedKey", alignment: .outerTrailing, traits: .alignment(.leading))

            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(verbatim: "Verbatim", alignment: .outerTrailing, traits: .alignment(.leading))

            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(alignment: .outerTrailing, traits: .height, .alignment(.leading))
        }
    }


    @Test func colorOverride() {
        let rectSize: CGSize = [120, 30]
        Snapshots.assertView("default", spacing: 10) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("No Override", color: .teal)
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("LocalizedKey", color: .teal, traits: .colorStyle(.orange))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(verbatim: "Verbatim", color: .teal, traits: .colorStyle(.orange))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption(color: .teal, traits: .height, .colorStyle(.orange))
        }

        Snapshots.assertView("specific", size: [200, 240], spacing: 10) {
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("No Override", color: .teal)
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Only Border", color: .teal, traits: .borderStyle(.orange))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Only Caption", color: .teal, traits: .captionStyle(.orange))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Both Styles", color: .teal, traits: .captionStyle(.orange), .borderStyle(.yellow))
            TestViews.quinaryGrayRect(size: rectSize)
            .floatingCaption("Style Trait", color: .teal, traits: .style(.orange))
        }
    }


    @Test func strokeStyle() {
        Snapshots.assertView("dashBorder", spacing: 10, colorSchemes: .all) {
            TestViews.quinaryGrayRect
            .floatingCaption(
                "`dashBorder`", alignment: .leading,
                traits: .borderStyle(.secondary), .dashBorder
            )
            TestViews.quinaryGrayRect
            .floatingCaption(
                "`shortDashBorder`", alignment: .leading,
                traits: .borderStyle(.secondary), .shortDashBorder
            )
        }

        Snapshots.assertView("dividerDash", spacing: 10, colorSchemes: .all) {
            ForEach(hashing: [CGFloat.one, 2, 4]) { borderWidth in
                TestViews.quinaryGrayRect
                .floatingCaption(
                    "`dividerDash \(borderWidth.description)`", alignment: .leading,
                    traits: .borderStyle(.secondary),
                    .dividerDashBorder(borderWidth)
                )
            }
        }
    }

}
