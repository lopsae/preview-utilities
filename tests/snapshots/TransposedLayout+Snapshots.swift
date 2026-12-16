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
        let tuples: [(name: String, orientations: [TransposeOrientation])] = [
            ("transposed", TransposeOrientation.allTransposed),
            ("nonTransposed", TransposeOrientation.allNonTransposed)
        ]

        for tuple in tuples {
            // "transposedExpandingWidth" & "nonTransposedExpandingWidth"
            Snapshots.assertView(tuple.name + "ExpandingWidth") {
                HStack(items: tuple.orientations, spacing: 10) { orientation in
                    Rectangle()
                    .fill(.yellow)
                    .frame(height: 40)
                    .overlay { Text.caption("expanding width") }
                    .overlayPath(stroke: .orange, strokeStyle: .solid(2)) { rect, path in
                        Paths.arrow(tip: rect.leadingCenterPoint, towards: .leading, size: .square(of: 10))
                        .add(to: &path)
                        Paths.arrow(tip: rect.trailingCenterPoint, towards: .trailing, size: .square(of: 10))
                        .add(to: &path)
                    }
                    .transposeLayout(orientation)
                }
                .frame(size: .square(of: 120))
                .border(.gray.secondary, width: 2)
            }

            // "transposedExpandingHeight" & "nonTransposedExpandingHeight"
            Snapshots.assertView(tuple.name + "ExpandingHeight") {
                VStack(items: tuple.orientations, spacing: 10) { orientation in
                    Rectangle()
                    .fill(.yellow)
                    .frame(width: 40)
                    .overlay {
                        Text.caption("expanding height")
                        .fixedSize(horizontal: false, vertical: true)
                        .transposeLayout(.upward)
                    }
                    .overlayPath(stroke: .orange, strokeStyle: .solid(2)) { rect, path in
                        Paths.arrow(tip: rect.topCenterPoint, towards: .top, size: .square(of: 10))
                        .add(to: &path)
                        Paths.arrow(tip: rect.bottomCenterPoint, towards: .bottom, size: .square(of: 10))
                        .add(to: &path)
                    }
                    .transposeLayout(orientation)
                }
                .frame(size: .square(of: 120))
                .border(.gray.secondary, width: 2)
            }
        }
    }


    @Test func multipleViews() {
        let views = Group {
            Text("First").font(.title)
            .foregroundStyle(.black.secondary)
            Text("Second").font(.body)
            .foregroundStyle(.orange.secondary)
            Image(systemName: "rainbow")
            .foregroundStyle(.teal.secondary)
        }

        Snapshots.assertView("normal") {
            TransposedLayout(isTransposed: false) { views }
            .border(.yellow.secondary, width: 2)
        }

        Snapshots.assertView("transposed") {
            TransposedLayout(isTransposed: true) { views }
            .rotationEffect(.degrees(90))
            .border(.yellow.secondary, width: 2)
        }
    }

}


// FIXME: Move to library.
extension View {

    func overlayPath<FillShapeStyle, StrokeShapeStyle>(
        fill: FillShapeStyle = .clear,
        stroke: StrokeShapeStyle = .clear,
        strokeStyle: StrokeStyle = .init(),
        pathMutator: @escaping PathShape.PathMutator
    ) -> some View
    where
        FillShapeStyle: ShapeStyle,
        StrokeShapeStyle: ShapeStyle
    {
        self.overlay {
            PathShape(pathMutator: pathMutator)
            .fill(fill)
            .stroke(stroke, style: strokeStyle)
        }
    }
}


// FIXME: Move to library.
extension StrokeStyle {

    static var solid: Self { .solid() }
    static func solid(
        _ width: CGFloat = .one,
        cap: CGLineCap = .butt,
        join: CGLineJoin = .miter,
        miterLimit: CGFloat = 10
    ) -> Self {
        .init(lineWidth: width, lineCap: cap, lineJoin: join, miterLimit: miterLimit)
    }

}
