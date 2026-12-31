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
struct AxialLineSnapshots {

    @Test func lineWidth() {
        Snapshots.assertView("horizontal", colorSchemes: .all) {
            VStack(items: [1, 2, 4, 8], spacing: 20) { lineWidth in
                AxialLine(.horizontal, style: .secondary, lineWidth: lineWidth)
            }
            .padding(.vertical, 16)
            .border(.red.secondary)
            .padding(.horizontal, 16)
        }

        Snapshots.assertView("vertical", colorSchemes: .all) {
            HStack(items: [1, 2, 4, 8], spacing: 20) { lineWidth in
                AxialLine(.vertical, style: .secondary, lineWidth: lineWidth)
            }
            .padding(.horizontal, 16)
            .border(.red.secondary)
            .padding(.vertical, 16)
        }
    }


    @Test func lineCaps() {
        // "horizontal" & "vertical"
        Axis.allCases.forEach { axis in
            Snapshots.assertView(axis.displayName) {
                let stack = AnyLayout.stack(along: axis.orthogonal, spacing: 20)
                stack(hashing: CGLineCap.allCases) { lineCap in
                    AxialLine(axis, style: .secondary, lineWidth: 16, lineCap: lineCap)
                }
                .padding(axis.orthogonal.edgeSet, 16)
                .border(.red.secondary)
                .padding(axis.edgeSet, 16)
            }
        }

        // "smallHorizontal" & "smallVertical"
        Axis.allCases.forEach { axis in
            let snapshotName = "small" + axis.displayName.capitalized
            Snapshots.assertView(snapshotName) {
                let stack = AnyLayout.stack(along: axis, spacing: 20)
                stack(hashing: [CGFloat(20), 30, 40]) { length in
                    let innerStack = AnyLayout.stack(along: axis.orthogonal, spacing: 20)
                    innerStack(hashing: CGLineCap.allCases) { lineCap in
                        AxialLine(axis, style: .gray, lineWidth: 30, lineCap: lineCap)
                        .border(.green.secondary, width: 2)
                        // TODO: add a hidden trait for floating caption.
                        .floatingCaption(
                            verbatim: length == 40 ? lineCap.displayName : "",
                            alignment: .outerBottomTrailing,
                            traits: .padding(.zero)
                        )
                    }
                    .frame(length: length, along: axis)
                }
            }
        }
    }

}
