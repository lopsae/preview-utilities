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
            FilledRectangle(.gray.tertiary)
            .innerAlignmentGrid(size: .square(of: 40), spacing: .square(of: 12)) { alignment in
                FloatingAlignedContainer(alignment: alignment, spacing: 4) { contentAlignments in
                    FilledRectangle(.teal.secondary)
                    Text(alignment.abbreviatedName)
                }
            }
        }
    }


    @Test func sizing() {
        Snapshots.assertView("zero", size: [300, 300]) {
            FilledRectangle(.gray.secondary)
            .border(.gray.secondary, width: 4)
            .innerAlignmentGrid(size: .square(of: 40), spacing: .square(of: 12)) { alignment in
                FloatingAlignedContainer(alignment: alignment, spacing: .zero) { contentAlignments in
                    FilledRectangle(.teal.tertiary)
                    .border(.teal.secondary, width: 1)
                }
            }
        }

        Snapshots.assertView("thick", size: [300, 300]) {
            let floatingSpacing: CGFloat = 10

            FilledRectangle(.gray.tertiary)
            .edgeGraticule(outsetSpacing: floatingSpacing)
            .innerAlignmentGrid(size: .square(of: 40), spacing: .square(of: 24)) { alignment in
                FloatingAlignedContainer(alignment: alignment, spacing: floatingSpacing) { contentAlignments in
                    FilledRectangle(.teal.secondary)
                    Text(alignment.abbreviatedName)
                }
            }
        }
    }


    @Test func rotation() {
        LayoutRotation.allCases.forEach { rotation in
            var snapshotSize: CGSize = [300, 400]
            var rectSize: CGSize = [40, 60]
            var gridSpacing: CGSize = [20, 10]
            if rotation.isTransposed {
                snapshotSize.transpose()
                rectSize.transpose()
                gridSpacing.transpose()
            }

            // FIXME: Also dry next grids.
            // "identityFlexible" & "downwardFlexible" & "inverseFlexible" & "upwardsFlexible"
            Snapshots.assertView(rotation.displayName + "Flexible", size: snapshotSize) {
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


// FIXME: Experimental.

extension View {

    func innerAlignmentGrid(
        size: CGSize,
        spacing: CGSize,
        @ViewBuilder content: @escaping (_ alignment: FloatingAlignment) -> some View
    ) -> some View {
        LazyVGrid(
            columns: .repeating(.fixed(size.width, spacing: spacing.width), count: 3),
            spacing: spacing.height
        ) {
            ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
                ZStack { self }
                .frame(height: size.height)
                .overlay {
                    ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                        content(alignment)
                    }
                }
            }
        }
        .fixedSize(horizontal: true, vertical: false)
    }

}
