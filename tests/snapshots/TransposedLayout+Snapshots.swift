//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


//@_spi(ItemStacks)
import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct TransposedLayoutSnapshots {

    // FIXME: Add snapshot tests for:
    // Transposed text with limited width
    // Transposed text with fixed size
    // Transposed rectangle with constrained width or height
    // Rectangle with height fixed inside layout, and height fixed outside layout.
    // With Width.
    // Snapshot multiple views.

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


    @Test func transposed() {
        Snapshots.assertView("transposedText") {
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

        Snapshots.assertView("nonTransposedText") {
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

        Snapshots.assertView("transposedFixedText") {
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

        Snapshots.assertView("nonTransposedFixedText") {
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

}
