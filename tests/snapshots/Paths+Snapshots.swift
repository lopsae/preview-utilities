//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities

import SwiftUI
import Testing


@MainActor
@Suite(.snapshotTesting)
struct PathsSnapshots {

    @Test func assumptions() {
        var path = Path()
        #expect(path.currentPoint == nil)

        path.move(to: [2, 3])
        #expect(path.currentPoint == [2, 3])
        path.addLine(to: [5, 7])
        #expect(path.currentPoint == [5, 7])

        path.closeSubpath()
        #expect(path.currentPoint == [2, 3])
    }


    @Test func arrow() {
        let edgesAndColors: [(edge: Edge, color: Color)] = [
            (.top,      .purple),
            (.leading,  .orange),
            (.bottom,   .blue),
            (.trailing, .green),
        ]

        Snapshots.assertView("all") {
            ZStack {
                PathShape { rect in
                    Paths.crosshair(at: rect.centerPoint)
                }
                .stroke(.black)

                let size: CGSize = [60, 40]
                let distance: CGFloat = 16
                let lineWidth: CGFloat = 8

                ForEach(edgesAndColors, id: \.edge) { edge, color in
                    PathShape { rect in
                        Paths.arrow(
                            tip: rect.centerPoint.adding(distance, towards: edge.opposite),
                            towards: edge,
                            size: edge.axis == .horizontal ? size : size.transposed
                        )
                    }
                    .stroke(color, lineWidth: lineWidth)
                }
            }
        } // Snapshot all

        for horizontal in [true, false] {
            let snapshotName = horizontal ? "sizingHorizontal" : "sizingVertical"
            Snapshots.assertView(snapshotName) {
                let baseSize: CGSize = [120, 30]
                let size = horizontal ? baseSize : baseSize.transposed
                let layout = horizontal
                    ? AnyLayout(VStackLayout(spacing: 10))
                    : AnyLayout(HStackLayout(spacing: 10))
                layout {
                    ForEach(edgesAndColors, id: \.edge) { edge, color in
                        PathShape { rect in
                            Paths.arrow(
                                tip: rect.edgeCenterPoint(on: edge),
                                towards: edge,
                                size: rect.size
                            )
                        }
                        .stroke(color, lineWidth: 4)
                        .frame(size: size)
                        .border(color.tertiary)
                    }
                }
            } // // Snapshot sizing...
        } // for
    }


    @Test func crosshair() {
        Snapshots.assertView("all") {
            VStack(spacing: 30) {
                TestViews.GraticuleRect { spacing, frame in
                    Paths.crosshair(at: .zero)
                    .stroke(.green)

                    Paths.crosshair(at: frame.centerPoint)
                    .stroke(.green)

                    Paths.crosshair(at: frame.maxPoint, length: spacing)
                    .stroke(.green)
                }

                TestViews.GraticuleRect { spacing, frame in
                    Paths.crosshair(at: [-spacing, -spacing])
                    .stroke(.green)

                    Paths.crosshair(at: frame.maxPoint.adding(x: spacing, y: spacing), length: spacing*2)
                    .stroke(.green)
                }
            }
        }
    }

}
