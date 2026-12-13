//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@_spi(ItemStacks)
@_spi(FractionalInterpolation)
import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct DebugGeometryModifierSnapshots {

    @Test func defaults() {
        Snapshots.assertView("default", colorSchemes: .all) {
            TestViews.quinaryGraySquare()
            .debugGeometry()
            .safeAreaPadding(20)
        }

        Snapshots.assertView("caption", size: [400, 240], colorSchemes: .all) {
            TestViews.quinaryGraySquare()
            .debugGeometry(.caption("_Formatted_ Caption"), .allGeometry)
            .safeAreaPadding(20)
            .offset(y: -10)
        }
    }


    @Test func geometryProperties() {
        Snapshots.assertView("sizes", size: [240, 200], spacing: 20) {
            TestViews.quinaryGrayRect()
            .debugGeometry(.height)
            TestViews.quinaryGrayRect()
            .debugGeometry(.width)
            TestViews.quinaryGrayRect()
            .debugGeometry(.size)
        }

        Snapshots.assertView("origin", size: [400, 200]) {
            TestViews.quinaryGraySquare()
            .debugGeometry(.origin)
        }

        Snapshots.assertView("safeAreas", size: [240, 200], spacing: 30) {
            TestViews.quinaryGrayRect(size: [120, 40])
            .debugGeometry(.safeAreas)
            .safeAreaPadding([20, 15])

            TestViews.quinaryGrayRect(size: [120, 40])
            .debugGeometry(.safeAreas)
        }

        Snapshots.assertView("cornerRadii", size: [240, 200], spacing: 40) {
            TestViews.quinaryGrayRect(size: [120, 40])
            .debugGeometry(.cornerRadii)
            .containerShape(.roundedRect(even: 5, odd: 10))

            TestViews.quinaryGrayRect(size: [120, 40])
            .debugGeometry(.cornerRadii)
        }

        Snapshots.assertView("allGeometry", size: [400, 240]) {
            TestViews.quinaryGraySquare()
            .debugGeometry(.allGeometry)
            .containerShape(.roundedRect(even: 5, odd: 10))
            .safeAreaPadding([20, 15])
            .offset(y: -10)
        }
    }


    @Test func visibility() {
        Snapshots.assertView("hidden", spacing: 20) {
            Group {
                TestViews.quinaryGrayRect(height: 40)
                .debugGeometry(.caption("default"), .size)
                TestViews.quinaryGrayRect(height: 40)
                .debugGeometry(.caption("`hidden`"), .size, .hidden)
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("visible", spacing: 20) {
            Group {
                TestViews.quinaryGrayRect(size: [120, 40])
                .debugGeometry(.caption("`visible(true)`"), .size, .visible(true))
                TestViews.quinaryGrayRect(size: [120, 40])
                .debugGeometry(.caption("`visible(false)`"), .size, .visible(false))
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("hideBorders", spacing: 20) {
            Group {
                TestViews.quinaryGrayRect(height: 30)
                .debugGeometry(.caption("default"))
                TestViews.quinaryGrayRect(height: 30)
                .debugGeometry(.caption("`hideBorders`"), .hideBorders)
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("hideInnerBorder", spacing: 20) {
            Group {
                TestViews.quinaryGrayRect(height: 30)
                .debugGeometry(.caption("default"))
                TestViews.quinaryGrayRect(height: 30)
                .debugGeometry(.caption("`hideInnerBorder`"), .hideInnerBorder)
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("hideOuterBorder", spacing: 20) {
            Group {
                TestViews.quinaryGrayRect(height: 30)
                .debugGeometry(.caption("default"))
                TestViews.quinaryGrayRect(height: 30)
                .debugGeometry(.caption("`hideOuterBorder`"), .hideOuterBorder)
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("hideSafeAreas", spacing: 10) {
            Group {
                TestViews.quinaryGrayRect
                .debugGeometry(.caption("`hideSafeAreas`"), .hideSafeAreas)
                TestViews.quinaryGrayRect
                .debugGeometry(.caption("precedence"), .hideSafeAreas, .safeAreasStyle(.orange))
                TestViews.quinaryGrayRect
                .debugGeometry(.caption("styled"), .safeAreasStyle(.orange))
            }
            .safeAreaPadding(10)
        }
    }


    @Test func bordersWidth() {
        Snapshots.assertView("hairline", spacing: 20) {
            TestViews.quinaryGrayRect()
            .debugGeometry(.hairline, .caption("`hairline`"))
            .safeAreaPadding(.horizontal, 20)
            TestViews.quinaryGrayRect()
            .debugGeometry(
                .caption("override"),
                .innerBorderWidth(10),
                .outerBorderWidth(10),
                .hairline,
            )
            .safeAreaPadding(.horizontal, 20)
        }

        let borderWidths: [CGFloat] = [.zero, 1, 2, 4, 8]

        Snapshots.assertView("bordersWidth", size: [200, 240]) {
            VStack(items: borderWidths, spacing: 20) { borderWidth in
                TestViews.quinaryGrayRect()
                .debugGeometry(.bordersWidth(borderWidth), .caption("`\(oneFractional: borderWidth)`"))
            }
            .safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("innerBorderWidth", size: [200, 240]) {
            VStack(items: borderWidths, spacing: 20) { borderWidth in
                TestViews.quinaryGrayRect()
                .debugGeometry(.innerBorderWidth(borderWidth), .caption("`\(oneFractional: borderWidth)`"))
            }
            .safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("outerBorderWidth", size: [200, 240]) {
            VStack(items: borderWidths, spacing: 20) { borderWidth in
                TestViews.quinaryGrayRect()
                .debugGeometry(.outerBorderWidth(borderWidth), .caption("`\(oneFractional: borderWidth)`"))
            }
            .safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("small") {
            VStack(items: [CGFloat.zero, 0.5, 1, 2], spacing: 20) { borderWidth in
                TestViews.quinaryGrayRect()
                .debugGeometry(.bordersWidth(borderWidth), .caption("`\(oneFractional: borderWidth)`"))
            }
            .safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("large") {
            VStack(items: [CGFloat(8), 10, 15], spacing: 20) { borderWidth in
                TestViews.quinaryGrayRect()
                .debugGeometry(.bordersWidth(borderWidth), .caption("`\(oneFractional: borderWidth)`"))
            }
            .safeAreaPadding(.horizontal, 20)
        }
    }


    @Test func styles() {
        Snapshots.assertView("innerBorder", spacing: 20, colorSchemes: .all) {
            Group {
                TestViews.quinaryGrayRect()
                .debugGeometry(.innerBorderStyle(.orange))
                TestViews.quinaryGrayRect()
                .debugGeometry(.innerBorderStyle(.primary))
                TestViews.quinaryGrayRect()
                .debugGeometry(.innerBorderStyle(.clear))
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("outerBorder", spacing: 20, colorSchemes: .all) {
            Group {
                TestViews.quinaryGrayRect()
                .debugGeometry(.outerBorderStyle(.orange))
                TestViews.quinaryGrayRect()
                .debugGeometry(.outerBorderStyle(.primary))
                TestViews.quinaryGrayRect()
                .debugGeometry(.outerBorderStyle(.clear))
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("safeAreas", spacing: 20, colorSchemes: .all) {
            Group {
                TestViews.quinaryGrayRect()
                .debugGeometry(.safeAreasStyle(.orange))
                TestViews.quinaryGrayRect()
                .debugGeometry(.safeAreasStyle(.primary))
                TestViews.quinaryGrayRect()
                .debugGeometry(.safeAreasStyle(.clear))
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("clearStyles", spacing: 20) {
            Group {
                TestViews.quinaryGrayRect()
                .debugGeometry(.caption("`clearStyles`"), .clearStyles)
                TestViews.quinaryGrayRect()
                .debugGeometry(
                    .caption("overwrites"),
                    .innerBorderStyle(.orange),
                    .outerBorderStyle(.orange),
                    .safeAreasStyle(.orange),
                    .clearStyles
                )
                TestViews.quinaryGrayRect()
                .debugGeometry(
                    .caption("overwritten"),
                    .clearStyles,
                    .innerBorderStyle(.orange),
                    .outerBorderStyle(.orange),
                    .safeAreasStyle(.orange),
                )
            }.safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("clearStylesExceptOnCenter", spacing: 20) {
            TestViews.quinaryGrayRect()
            .debugGeometry(.caption("leading"), .alignment(.leading), .clearStylesExceptOnCenter)
            .safeAreaPadding(.horizontal, 20)
            TestViews.quinaryGrayRect()
            .debugGeometry(.caption("center"), .alignment(.center), .clearStylesExceptOnCenter)
            .safeAreaPadding(.horizontal, 20)
            TestViews.quinaryGrayRect()
            .debugGeometry(.caption("trailing"), .alignment(.trailing), .clearStylesExceptOnCenter)
            .safeAreaPadding(.horizontal, 20)
        }
    }


    @Test func captions() {
        Snapshots.assertView("localized") {
            TestViews.quinaryGraySquare()
            .debugGeometry(.caption("Caption `monospaced`\nNewLine _Formatted_"))
            .safeAreaPadding(20)
        }

        Snapshots.assertView("verbatim") {
            TestViews.quinaryGraySquare()
            .debugGeometry(.caption(verbatim: "Verbatim caption\nNewLines\n_No Formatting_"))
            .safeAreaPadding(20)
        }
    }


    @Test func alignments() {
        Snapshots.assertView("all", colorSchemes: .all) {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    .caption(verbatim: alignment.abbreviatedName),
                    .alignment(alignment),
                    .clearStylesExceptOnCenter
                )
            }
        }

        Snapshots.assertView("traits", spacing: 20) {
            TestViews.quinaryGrayRect()
            .debugGeometry(.caption("Outer"), .outerAlignment)
            TestViews.quinaryGrayRect()
            .debugGeometry(.caption("Inner"), .innerAlignment)
        }

        let baseTraits: (FloatingAlignment) -> DebugGeometryModifier.Configuration.Trait = { alignment in
            .traits([
                .caption(verbatim: alignment.abbreviatedName),
                .alignment(alignment),
                .innerBorderStyle(.red.opacity(0.6)),
                .outerBorderStyle(.blue.opacity(0.6)),
                .clearStylesExceptOnCenter,
                .drawsCaptionBorder
            ])
        }

        Snapshots.assertView("allWithBorders") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment)
                )
            }
        }

        Snapshots.assertView("hairline") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .hairline,
                )
            }
        }

        Snapshots.assertView("thickBorders") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .bordersWidth(10),
                )
            }
        }

        Snapshots.assertView("thickInner") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .innerBorderWidth(10),
                    .outerBorderWidth(2),
                )
            }
        }

        Snapshots.assertView("thickOuter") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .innerBorderWidth(2),
                    .outerBorderWidth(10),
                )
            }
        }

        Snapshots.assertView("clearHairline") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .hairline,
                    .clearStyles
                )
            }
        }

        Snapshots.assertView("clearThickBorders") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .bordersWidth(10),
                    .clearStyles
                )
            }
        }

        Snapshots.assertView("hideBorders") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .hideBorders
                )
            }
        }

        Snapshots.assertView("hideBordersIgnoresBorderWidth") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                ClearRectangle()
                .debugGeometry(
                    baseTraits(alignment),
                    .hideBorders,
                    .bordersWidth(10)
                )
            }
        }
    }


    @Test func smallSizes() {
        // BUG: Snapshot shows a tiny mismatch between safe area rects and outer stroke.
        Snapshots.assertView("zero") {
            VStack.expandingWidth(alignment: .leading) {
                TestViews.quinaryGraySquare(length: .zero)
                .debugGeometry()
                .safeAreaPadding([.top, .leading], 20)
                TestViews.quinaryGraySquare(length: .zero)
                .debugGeometry(.caption("Caption still visible"), .size)
                .safeAreaPadding([.top, .leading], 20)
            }
            .padding(20)
        }

        Snapshots.assertView("safeAreas", layout: .hStackTop, spacing: 20) {
            VStack(items: [CGFloat(0), 0.5, 1, 2, 4], spacing: 10) { length in
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .safeAreaPadding(10)
            }
            VStack(items: [CGFloat(6), 8, 10, 12], spacing: 10) { length in
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .safeAreaPadding(10)
            }
        }

        Snapshots.assertView("horizontal", spacing: 20) {
            ForEach(hashing: [CGFloat(0), 1, 2, 4, 8, 10, 12]) { height in
                TestViews.quinaryGrayRect(size: [120, height])
                .debugGeometry()
                .safeAreaPadding(.horizontal, 20)
            }
        }

        Snapshots.assertView("vertical", layout: .hStack, spacing: 20) {
            ForEach(hashing: [CGFloat(0), 1, 2, 4, 8, 10, 12]) { width in
                TestViews.quinaryGrayRect(size: [width, 120])
                .debugGeometry()
                .safeAreaPadding(.vertical, 20)
            }
        }
    }


    @Test func safeAreaInsets() {
        Snapshots.assertView("all") {
            TestViews.quinaryGraySquare()
            .debugGeometry(.safeAreaInsets)
            .safeAreaPadding([10, 20, 30, 40])
        }

        Snapshots.assertView("each", layout: .hStack, spacing: 20) {
            let length: CGFloat = 40
            let padding: CGFloat = 20

            VStack(spacing: 20) {
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .safeAreaPadding(.top, padding)
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .safeAreaPadding(.leading, padding)
            }
            VStack(spacing: 20) {
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .safeAreaPadding(.trailing, padding)
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .safeAreaPadding(.bottom, padding)
            }
        }

        Snapshots.assertView("container") {
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect()
                .debugGeometry()
                .multiply(3)
            }
            .border(.orange.secondary, width: 2)
            .safeAreaPadding([10, 15, 20, 25])
            .border(.gray.quinary, width: 1)
        }

        Snapshots.assertView("negativePads") {
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect(size: [100, 20])
                .debugGeometry()
                .padding(.top, -10)

                TestViews.quinaryGrayRect()
                .debugGeometry()
                .padding(.leading, -10)
                .padding(.trailing, 10)

                TestViews.quinaryGrayRect()
                .debugGeometry()
                .padding(.trailing, -10)
                .padding(.leading, 10)

                TestViews.quinaryGrayRect(size: [140, 20])
                .debugGeometry()
                .padding(.not(.top), -10)
            }
            .border(.orange.secondary, width: 2)
            .safeAreaPadding(20)
            .border(.gray.quinary, width: 1)
        }

        Snapshots.assertView("offsets") {
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect()
                .debugGeometry()
                .offset(x: -5, y: -5)

                TestViews.quinaryGrayRect()
                .debugGeometry()
                .offset(x: -10)

                TestViews.quinaryGrayRect()
                .debugGeometry()
                .offset(x: 10)

                TestViews.quinaryGrayRect()
                .debugGeometry()
                .offset(y: 5)
            }
            .border(.orange.secondary, width: 2)
            .safeAreaPadding(20)
            .border(.gray.quinary, width: 1)
        }

        Snapshots.assertView("innerSafeAreas") {
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect(size: [120, 10])
                .debugGeometry()
                .safeAreaPadding(.top, 10)
                .border(.orange)

                TestViews.quinaryGrayRect(size: [110, 20])
                .debugGeometry()
                .safeAreaPadding(.leading, 10)

                TestViews.quinaryGrayRect(size: [110, 20])
                .debugGeometry()
                .safeAreaPadding(.trailing, 10)

                TestViews.quinaryGrayRect(size: [100, 10])
                .debugGeometry()
                .safeAreaPadding(10)
            }
            .border(.orange.secondary, width: 2)
            .safeAreaPadding([20, 10])
            .border(.gray.quinary, width: 1)
        }
    }


    @Test func cornerRadii() {
        Snapshots.assertView("all", size: [260, 200]) {
            TestViews.quinaryGraySquare()
            .debugGeometry(.cornerRadii)
            .containerShape(.roundedRect(radii: [10, 20, 30, 40]))
            .safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("each", layout: .vStack, spacing: 20) {
            let length: CGFloat = 60
            let radius: CGFloat = 20

            HStack(spacing: 20) {
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .containerShape(.roundedRect(radii: .init(topLeading: radius)))

                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .containerShape(.roundedRect(radii: .init(topTrailing: radius)))
            }
            HStack(spacing: 20) {
                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .containerShape(.roundedRect(radii: .init(bottomLeading: radius)))

                TestViews.quinaryGraySquare(length: length)
                .debugGeometry()
                .containerShape(.roundedRect(radii: .init(bottomTrailing: radius)))
            }
        }

        Snapshots.assertView("container", size: [260, 300]) {
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect(size: [120, 60])
                .debugGeometry(.cornerRadii)
                .multiply(3)
            }
            .border(.orange.secondary, width: 2)
            .containerShape(.roundedRect(leading: 15, trailing: 30))
        }

        Snapshots.assertView("ignoreConcentricCorners", size: [260, 300], spacing: 40) {
            Group {
                TestViews.quinaryGrayRect(height: 40)
                .debugGeometry(.caption("default"), .cornerRadii)
                TestViews.quinaryGrayRect(height: 40)
                .debugGeometry(.caption("`ignoreConcentricCorners`"), .cornerRadii, .ignoreConcentricCorners)
                TestViews.quinaryGrayRect(height: 40)
                .debugGeometry(.caption("`followConcentricCorners`"), .cornerRadii, .ignoreConcentricCorners, .followConcentricCorners)
            }
            .containerShape(.roundedRect(leading: 15, trailing: 25))
            .safeAreaPadding(.horizontal, 20)
        }

        Snapshots.assertView("paddings", size: [260, 360]) {
            let height: CGFloat = 60
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect(.expandingWidth, .height(height))
                .debugGeometry(.cornerRadii)
                .padding(.horizontal, 10)

                TestViews.quinaryGrayRect(.expandingWidth, .height(height))
                .debugGeometry(.cornerRadii)
                .padding(.horizontal, 10)

                TestViews.quinaryGrayRect(.expandingWidth, .height(height))
                .debugGeometry(.cornerRadii)
                .padding(.not(.top), 10)
            }
            .debugGeometry(
                .cornerRadii,
                .alignment(.outerBottomLeading),
                .innerBorderStyle(.orange.secondary),
                .outerBorderStyle(.gray.quaternary),
                .bordersWidth(2)
            )
            .containerShape(.roundedRect(leading: 20, trailing: 40))
            .frame(width: 120)
        }

        Snapshots.assertView("negativePaddings", size: [260, 360]) {
            let height: CGFloat = 60
            VStack(spacing: 20) {
                TestViews.quinaryGrayRect(.expandingWidth, .height(height))
                .debugGeometry(.cornerRadii)
                .padding(.horizontal, 10)
                .padding(.top, -10)

                TestViews.quinaryGrayRect(.expandingWidth, .height(height))
                .debugGeometry(.cornerRadii)
                .padding(.horizontal, -10)

                TestViews.quinaryGrayRect(.expandingWidth, .height(height+20))
                .debugGeometry(.cornerRadii)
                .padding(.not(.top), -10)
            }
            .debugGeometry(
                .cornerRadii,
                .alignment(.outerBottomLeading),
                .innerBorderStyle(.orange.secondary),
                .outerBorderStyle(.gray.quaternary),
                .bordersWidth(2)
            )
            .containerShape(.roundedRect(leading: 20, trailing: 40))
            .frame(width: 120)
        }

        Snapshots.assertView("innerOffsets", size: [260, 360]) {
            let height: CGFloat = 60
            VStack(spacing: 30) {
                TestViews.quinaryGrayRect(size: [100, height])
                .debugGeometry(.cornerRadii)
                .offset(y: 10)

                TestViews.quinaryGrayRect(size: [120, height])
                .debugGeometry(.cornerRadii)

                TestViews.quinaryGrayRect(size: [140, height])
                .debugGeometry(.cornerRadii)
                .offset(y: -10)
            }
            .frame(width: 120)
            .debugGeometry(
                .cornerRadii,
                .alignment(.outerBottomLeading),
                .innerBorderStyle(.orange.secondary),
                .outerBorderStyle(.gray.quaternary),
                .bordersWidth(2)
            )
            .containerShape(.roundedRect(radii: [12, 15, 27, 29]))
        }

        Snapshots.assertView("outerOffsets", size: [260, 360]) {
            let height: CGFloat = 60
            VStack(spacing: 10) {
                TestViews.quinaryGrayRect(size: [100, height])
                .debugGeometry(.cornerRadii)
                .offset(y: -10)

                TestViews.quinaryGrayRect(size: [120, height])
                .debugGeometry(.cornerRadii)

                TestViews.quinaryGrayRect(size: [140, height+20])
                .debugGeometry(.cornerRadii)
                .offset(y: +10)
            }
            .frame(width: 120)
            .debugGeometry(
                .cornerRadii,
                .alignment(.outerBottomLeading),
                .innerBorderStyle(.orange.secondary),
                .outerBorderStyle(.gray.quaternary),
                .bordersWidth(2)
            )
            .containerShape(.roundedRect(radii: [12, 15, 27, 29]))
        }

        Snapshots.assertView("safeAreas", size: [260, 260]) {
            TestViews.quinaryGrayRect(.expanding)
            .debugGeometry(.cornerRadii)
            .safeAreaPadding([20, 10])
            .debugGeometry(
                .cornerRadii,
                .alignment(.outerBottomLeading),
                .innerBorderStyle(.orange.secondary),
                .outerBorderStyle(.gray.quaternary),
                .bordersWidth(2)
            )
            .containerShape(.roundedRect(radii: [32, 35, 47, 49]))
            .frame(size: [180, 100])
        }
    }

}


// MARK: Experimental


private extension View {

    func multiply(_ count: Int) -> some View {
        ForEach(0 ..< count, id: \.self) { _ in self }
    }

}
