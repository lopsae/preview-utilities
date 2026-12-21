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

        Snapshots.assertView("expandingRect", size: [300, 300]) {
            let rectLength: CGFloat = 40
            let spacing: CGFloat = 12
            LazyVGrid(
                columns: .repeating(.fixed(rectLength, spacing: spacing), count: 3),
                spacing: spacing
            ) {
                ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
                    FilledRectangle(.gray.tertiary, size: .square(of: rectLength))
                    .overlay {
                        ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                            FloatingAlignedContainer(alignment: alignment, spacing: 4) { contentAlignments in
                                FilledRectangle(.teal.secondary)
                                Text(alignment.abbreviatedName)
                            }
                        }
                    }
                }
            }
            .fixedSize(horizontal: true, vertical: false)
        }
    }


    @Test func sizing() {
        // FIXME: LazyVGrid could be DRYed with a helper view extension function.
        Snapshots.assertView("zero", size: [300, 300]) {
            let rectLength: CGFloat = 40
            let spacing: CGFloat = 12
            LazyVGrid(
                columns: .repeating(.fixed(rectLength, spacing: spacing), count: 3),
                spacing: spacing
            ) {
                ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
                    FilledRectangle(.gray.secondary, size: .square(of: rectLength))
                    .border(.gray.secondary, width: 4)
                    .overlay {
                        ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                            FloatingAlignedContainer(alignment: alignment, spacing: .zero) { contentAlignments in
                                FilledRectangle(.teal.tertiary)
                                .border(.teal.secondary, width: 1)
                            }
                        }
                    }
                }
            }
            .fixedSize(horizontal: true, vertical: false)
        }

        Snapshots.assertView("thick", size: [300, 300]) {
            let rectLength: CGFloat = 40
            let spacing: CGFloat = 24
            LazyVGrid(
                columns: .repeating(.fixed(rectLength, spacing: spacing), count: 3),
                spacing: spacing
            ) {
                let floatingSpacing: CGFloat = 10
                ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
                    FilledRectangle(.gray.tertiary, size: .square(of: rectLength))
                    .edgeGraticule(outsetSpacing: floatingSpacing)
                    .overlay {
                        ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                            FloatingAlignedContainer(alignment: alignment, spacing: floatingSpacing) { contentAlignments in
                                FilledRectangle(.teal.secondary)
                                Text(alignment.abbreviatedName)
                            }
                        }
                    }
                }
            }
            .fixedSize(horizontal: true, vertical: false)
        }
    }


    @Test func rotated() {
        LayoutRotation.allCases.forEach { rotation in
            var snapshotSize: CGSize = [300, 400]
            var rectSize: CGSize = [40, 60]
            var gridSpacing: CGSize = [20, 10]
            if rotation.isTransposed {
                snapshotSize.transpose()
                rectSize.transpose()
                gridSpacing.transpose()
            }

            // "identityFlexible" & "downwardFlexible" & "inverseFlexible" & "upwardsFlexible"
            Snapshots.assertView(rotation.displayName + "Flexible", size: snapshotSize) {
                let spacing: CGFloat = 4
                LazyVGrid(
                    columns: .repeating(.fixed(rectSize.width, spacing: gridSpacing.width), count: 3),
                    spacing: gridSpacing.height
                ) {
                    ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
                        FilledRectangle(.gray.tertiary, size: rectSize)
                        .overlay {
                            ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                                FloatingAlignedContainer(alignment: alignment, spacing: 2, rotation: rotation) { contentAlignments in
                                    FilledRectangle(.teal.secondary)
                                    .debugAlignmentGuide(contentAlignments.content)
                                    Text("\(alignment.abbreviatedName) flexible")
                                    .font(.caption)
                                }
                            }
                        }
                    }
                }
                .fixedSize(horizontal: true, vertical: false)
            } // Snapshots.assertView
        } // forEach

        LayoutRotation.allCases.forEach { rotation in
            var snapshotSize: CGSize = [350, 350]
            var rectSize: CGSize = [30, 50]
            var gridSpacing: CGSize = [50, 10]
            if rotation.isTransposed {
                snapshotSize.transpose()
                rectSize.transpose()
                gridSpacing.transpose()
            }

            // "identityFixed" & "downwardFixed" & "inverseFixed" & "upwardsFixed"
            Snapshots.assertView(rotation.displayName + "Fixed", size: snapshotSize) {
                LazyVGrid(
                    columns: .repeating(.fixed(rectSize.width, spacing: gridSpacing.width), count: 3),
                    spacing: gridSpacing.height
                ) {
                    ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
                        FilledRectangle(.gray.tertiary, size: rectSize)
                        .overlay {
                            ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                                FloatingAlignedContainer(alignment: alignment, spacing: 4, rotation: rotation) { contentAlignments in
                                    FilledRectangle(.teal.secondary)
                                    .debugAlignmentGuide(contentAlignments.content)
                                    Text("\(alignment.abbreviatedName) fix")
                                    .font(.caption.monospaced())
                                    .fixedSize()
                                }
                            }
                        }
                    }
                }
                .fixedSize(horizontal: true, vertical: false)
            } // Snapshots.assertView
        } // forEach
    }

}


// FIXME: Move to geometry additions.
extension CGSize {

    mutating func transpose() {
        self = self.transposed
    }

}
