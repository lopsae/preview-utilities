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
struct TransposedLayoutSnapshots {

    @Test func layout() {
        Snapshots.assertView("default", colorSchemes: .all) {
            TransposedLayout {
                Text("Sphinx of Black Quartz")
            }
            .border(.yellow.secondary, width: 2)
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }

        Snapshots.assertView("rotated", colorSchemes: .all) {
            TransposedLayout {
                Text("Sphinx of Black Quartz")
            }
            .rotationEffect(.degrees(90), anchor: .center)
            .border(.yellow.secondary, width: 2)
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }
    }


    @Test func texts() {
        Snapshots.assertView("transposed") {
            HStack(spacing: 10) {
                Text("Sphinx of Black Quartz, Judge my Vow.")
                .transposeLayout(.downward)
                .border(.yellow.secondary, width: 2)

                Text("Sphinx of Black Quartz, Judge my Vow.")
                .transposeLayout(.upward)
                .border(.yellow.secondary, width: 2)
            }
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }

        Snapshots.assertView("nonTransposed") {
            VStack(spacing: 10) {
                Text("Sphinx of Black Quartz, Judge my Vow.")
                .transposeLayout(.normal)
                .border(.yellow.secondary, width: 2)

                Text("Sphinx of Black Quartz, Judge my Vow.")
                .transposeLayout(.inverse)
                .border(.yellow.secondary, width: 2)
            }
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }

        Snapshots.assertView("transposedFixed") {
            HStack(spacing: 10) {
                Text("Sphinx of Black Quartz,\nJudge my Vow.")
                .fixedSize()
                .transposeLayout(.downward)
                .border(.yellow.secondary, width: 2)

                Text("Sphinx of Black Quartz,\nJudge my Vow.")
                .fixedSize()
                .transposeLayout(.upward)
                .border(.yellow.secondary, width: 2)
            }
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }

        Snapshots.assertView("nonTransposedFixed") {
            VStack(spacing: 10) {
                Text("Sphinx of Black Quartz,\nJudge my Vow.")
                .fixedSize()
                .transposeLayout(.normal)
                .border(.yellow.secondary, width: 2)

                Text("Sphinx of Black Quartz,\nJudge my Vow.")
                .fixedSize()
                .transposeLayout(.inverse)
                .border(.yellow.secondary, width: 2)
            }
            .frame(size: .square(of: 150))
            .border(.gray.secondary, width: 2)
        }
    }

    @Test func rects() {
        Snapshots.assertView("transposedExpandingWidth") {
            HStack(items: TransposeOrientation.allTransposed, spacing: 10) { orientation in
                Rectangle()
                .fill(.yellow)
                .frame(height: 40)
                .transposeLayout(orientation)
            }
            .frame(size: .square(of: 120))
            .border(.gray.secondary, width: 2)
        }

        Snapshots.assertView("transposedExpandingHeight") {
            VStack(items: TransposeOrientation.allTransposed, spacing: 10) { orientation in
                Rectangle()
                .fill(.yellow)
                .frame(width: 40)
                .transposeLayout(orientation)
            }
            .frame(size: .square(of: 120))
            .border(.gray.secondary, width: 2)
        }
    }

    // FIXME: Add snapshot tests for:
    // Transposed rectangle with constrained width or height
    // Rectangle with height fixed inside layout, and height fixed outside layout.
    // With Width.
    // Snapshot multiple views.

}
