//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@_spi(ItemStacks)
import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotRecaptureFailed)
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
        // FIXME: These could be DRYed.

        Snapshots.assertView("horizontal") {
            VStack(items: CGLineCap.allCases, spacing: 20) { lineCap in
                AxialLine(.horizontal, style: .secondary, lineWidth: 16, lineCap: lineCap)
            }
            .padding(.vertical, 16)
            .border(.red.secondary)
            .padding(.horizontal, 16)
        }

        Snapshots.assertView("vertical") {
            HStack(items: CGLineCap.allCases, spacing: 20) { lineCap in
                AxialLine(.vertical, style: .secondary, lineWidth: 16, lineCap: lineCap)
            }
            .padding(.horizontal, 16)
            .border(.red.secondary)
            .padding(.vertical, 16)
        }

        Snapshots.assertView("smallHorizontal") {
            HStack(items: [CGFloat(20), 30, 40], spacing: 20) { length in
                VStack(items: CGLineCap.allCases, spacing: 20) { lineCap in
                    AxialLine(.horizontal, style: .gray, lineWidth: 30, lineCap: lineCap)
                    .border(.green.secondary, width: 2)
                    // TODO: add a hidden trait for floating caption.
                    .floatingCaption(
                        verbatim: length == 40 ? lineCap.displayName : "",
                        alignment: .outerBottomTrailing,
                        .padding(.zero)
                    )
                }
                .frame(width: length)
            }
        }

        Snapshots.assertView("smallVertical") {
            VStack(items: [CGFloat(20), 30, 40], spacing: 20) { length in
                HStack(items: CGLineCap.allCases, spacing: 20) { lineCap in
                    AxialLine(.vertical, style: .gray, lineWidth: 30, lineCap: lineCap)
                    .border(.green.secondary, width: 2)
                    // TODO: add a hidden trait for floating caption.
                    .floatingCaption(
                        verbatim: length == 40 ? lineCap.displayName : "",
                        alignment: .outerBottomTrailing,
                        .padding(.zero)
                    )
                }
                .frame(height: length)
            }
        }

    }

}
