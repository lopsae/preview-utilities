//
//  Preview Utilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


nonisolated
struct StarShape: Shape {

    let points: Int

    /// Determines the distance of the concave vertices, from the star's edge to the star's center.
    let concaveVertexRatio: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = rect.centerPoint
        let outerRadius = rect.size.minComponent / 2
        let innerRadius = outerRadius * concaveVertexRatio

        let step: Angle = .turn(1/points.asDouble)
        let halfStep = step / 2

        for index in 0 ..< points {
            // First point points upwards.
            let outerAngle = step * index.asDouble - .turn(1/4)
            let innerAngle = outerAngle + halfStep

            let outerPoint = outerAngle.cosSinPoint
            .multiplying(by: outerRadius)
            .adding(point: center)

            let innerPoint = innerAngle.cosSinPoint
            .multiplying(by: innerRadius)
            .adding(point: center)

            if index == .zero {
                path.move(to: outerPoint)
            } else {
                path.addLine(to: outerPoint)
            }
            path.addLine(to: innerPoint)
        }
        path.closeSubpath()

        return path
    }
}


// MARK: Previews


#Preview(traits: .iPhoneProSizeLayout) {
    @Previewable @State var points: Double = 10
    @Previewable @State var vertexRatio: Double = 0.8

    VStack {
        Slider.captioned(
            "Points", value: $points, in: 1...20,
            valueFormat: .arithmeticRoundedInteger)
        Slider.captioned(
            "Vertex Ratio", value: $vertexRatio, in: 0...1,
            currentValueFormat: .fractionLength(2),
            boundsValueFormat: .arithmeticRoundedInteger)
    }.padding()

    StarShape(
        points: points.arithmeticRoundedInt,
        concaveVertexRatio: vertexRatio
    )
    .fill(.cyan.gradient)
}
