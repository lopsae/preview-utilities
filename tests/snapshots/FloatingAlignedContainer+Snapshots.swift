//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


@testable import PreviewUtilities

import Testing
import SwiftUI


@Suite(.snapshotTesting)
struct FloatingAlignedContainerSnapshots {

    @Test func alignments() {
        Snapshots.assertView("all") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                FloatingAlignedContainer(alignment: alignment, spacing: 2) { alignments in
                    Rectangle().fill(.teal.secondary)
                    .frame(squareOf: 25)

                    Text(alignment.abbreviatedName)
                    .font(.caption)
                    .background(.gray.secondary)
                }
            }
        }

        Snapshots.assertView("multiline") {
            TestViews.quinaryGraySquare()
            .overlayFloatingAlignments { alignment in
                FloatingAlignedContainer(alignment: alignment, spacing: 2) { alignments in
                    Text(alignment.multilineName)
                    .font(.caption.pointSize(6))
                    .background(.gray.secondary)
                }
            }
        }
    }

    @Test func contentFit() {
        // "trailingFixedText" & "centerFixedText" & "leadingFixedText"
        FloatingAlignment.HorizontalAlignment.allCases.forEach { horizontalAlignment in
            Snapshots.assertView(horizontalAlignment.displayName + "FixedText") {
                let offset: CGFloat = switch horizontalAlignment {
                case .leading: 25
                case .center: .zero
                case .trailing: -25
                }
                TestViews.quinaryGrayRect(size: [50, 100])
                .overlay {
                    ForEach(FloatingAlignment.allCases(withHorizontal: horizontalAlignment)) { alignment in
                        FloatingAlignedContainer(alignment: alignment, spacing: 4) { contentAlignments in
                            Text("Sphinx of black\nquartz, judge.")
                            .font(.body.pointSize(8))
                            .fixedSize()
                            .border(.gray.tertiary, width: 1)
                            .debugAlignmentGuide(contentAlignments.content)
                        }
                    }
                }
                .offset(x: offset)
            } // assertView
        } // forEach

        // "trailingFlexibleText" & "centerFlexibleText" & "leadingFlexibleText"
        FloatingAlignment.HorizontalAlignment.allCases.forEach { horizontalAlignment in
            Snapshots.assertView(horizontalAlignment.displayName + "FlexibleText") {
                let offset: CGFloat = switch horizontalAlignment {
                case .leading: 25
                case .center: .zero
                case .trailing: -25
                }
                TestViews.quinaryGrayRect(size: [50, 100])
                .overlay {
                    ForEach(FloatingAlignment.allCases(withHorizontal: horizontalAlignment)) { alignment in
                        FloatingAlignedContainer(alignment: alignment, spacing: 4) { contentAlignments in
                            Text("Sphinx of black.")
                            .font(.body.pointSize(8))
                            .border(.gray.tertiary, width: 1)
                            .debugAlignmentGuide(contentAlignments.content)
                        }
                    }
                }
                .offset(x: offset)
            } // assertView
        } // forEach
    }

    // FIXME: Snapshot:
    // long text with fixed size + expanding background
    // long text with wrapping + expanding rect
    // zero spacing
    // thick spacing
    // transposed for each orientation
    // transposed for each orientation with spacing and debug alignments

}
