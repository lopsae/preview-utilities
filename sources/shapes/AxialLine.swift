//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


/// Line drawn along a given axis, within the bounds of the view.
///
/// This view expands along the given axis and uses the line width as its size length across
/// the axis. For example an horizontal line will expand horizontally, and will have a height equal
/// to the line width specified in the line stroke style.
///
/// The line is always drawn strictly within the boundaries of the view. For protruding line caps
/// the line path is shortened to keep the drawn shape bounded. If there is not enough space to draw
/// the line within the view bounds, no line is drawn.
public struct AxialLine<Style: ShapeStyle>: View {

    let axis: Axis
    let style: Style
    let strokeStyle: StrokeStyle


    public init(
        _ axis: Axis,
        style: Style,
        strokeStyle: StrokeStyle
    ) {
        self.axis = axis
        self.style = style
        self.strokeStyle = strokeStyle
    }

    public init(
        _ axis: Axis,
        style: Style,
        lineWidth: CGFloat,
        lineCap: CGLineCap = .butt,
        dash: [CGFloat] = [],
        dashPhase: CGFloat = .zero
    ) {
        self.axis = axis
        self.style = style
        self.strokeStyle = .init(
            lineWidth: lineWidth, lineCap: lineCap,
            dash: dash, dashPhase: dashPhase
        )
    }


    @_documentation(visibility: internal)
    public var body: some View {
        LineShape(axis, padCaps: strokeStyle.lineCap.isProtruding)
        .stroke(style, style: strokeStyle)
        .frame(length: strokeStyle.lineWidth, along: axis.orthogonal)
    }

}


extension AxialLine {

    /// Shape with a line drawn along the given axis, in the middle of its bounds.
    ///
    /// The line path extends along the axis in the middle of the shape bounds.
    ///
    /// When `padCaps` is enabled, the start and end points are offset half the length of the shape
    /// bounds across the given axis to accommodate stroke styles like `CGLineCap/round` which
    /// drawing protrudes beyond the end of the path start and end. The offset allows the drawing of
    /// the stroke to stay bounded within the shape bounds.
    ///
    /// When `padCaps` is disabled, the start and end points of the line will touch the edges of the
    /// shape bounds.
    nonisolated
    struct LineShape: Shape {
        let axis: Axis
        let padCaps: Bool

        init(_ axis: Axis, padCaps: Bool = false) {
            self.axis = axis
            self.padCaps = padCaps
        }

        func path(in rect: CGRect) -> Path {
            let halfAcross = rect.size.length(along: axis.orthogonal) / 2
            let distanceToEdge = padCaps ?  halfAcross : .zero
            let lengthAlong = rect.size.length(along: axis)

            // Available length should be greater that the distance to edge. Drawing a line with a
            // length of zero results in artifacts for certain line caps.
            if distanceToEdge * 2 >= lengthAlong {
                // Not enough space to fit the line.
                return .init()
            }

            let lineLength = lengthAlong - distanceToEdge * 2

            let startPoint = CGPoint(on: axis, along: distanceToEdge, across: halfAcross)
                .adding(point: rect.origin)
            let endPoint = startPoint.adding(lineLength, along: axis)

            var path = Path()
            path.move(to: startPoint)
            path.addLine(to: endPoint)
            return path
        }
    }

}


private extension CGLineCap {

    /// Indicates if the line cap extends beyond the end of the path when drawn.
    var isProtruding: Bool {
        switch self {
        case .butt:   false
        case .round:  true
        case .square: true
        @unknown default: false
        }
    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: - Previews


#Preview("Default", traits: .paddingSpacing, .fixedHeaderFooter, PreviewContent.layout) {
    VStack(items: [CGFloat(2), 4, 8], spacing: SpacingDefaults.padding) { lineWidth in
        AxialLine(.horizontal, style: .red.secondary, lineWidth: lineWidth)
        .padding()
        .debugGeometry(.hairline)
    }

    HStack(items: [CGFloat(2), 4, 8], spacing: SpacingDefaults.padding) { lineWidth in
        AxialLine(.vertical, style: .red.secondary, lineWidth: lineWidth)
        .padding()
        .debugGeometry(.hairline)
    }

    VisibleSpacer()
}


// MARK: LineCaps

#Preview("LineCaps", traits: .spacing(30), .fixedHeaderFooter, PreviewContent.layout) {
    let lineWidth: CGFloat = 40
    VStack(items: CGLineCap.allCases, spacing: 30) { lineCap in
        AxialLine(.horizontal, style: .red.secondary, lineWidth: lineWidth, lineCap: lineCap)
        .floatingCaption(
            verbatim: lineCap.displayName.capitalized,
            alignment: .outerBottomTrailing,
            .captionStyle(.green), .borderStyle(.green.tertiary),
            .borderWidth(4)
        )
    }

    HStack(items: CGLineCap.allCases, spacing: 30) { lineCap in
        AxialLine(.vertical, style: .red.secondary, lineWidth: lineWidth, lineCap: lineCap)
        .floatingCaption(
            verbatim: lineCap.displayName.capitalized,
            alignment: .outerBottomTrailing,
            .captionStyle(.green), .borderStyle(.green.tertiary),
            .borderWidth(4)
        )
    }

    VisibleSpacer()
}


// MARK: SmallSize

#Preview("SmallSize", traits: .spacing(40), .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var fixedLength: CGFloat = 30

    Slider.captioned(
        "Fixed Length", value: $fixedLength, in: 0...100,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger)

    ForEach(hashing: Axis.allCases) { axis in
        let stack = AnyLayout.stack(along: axis.orthogonal, spacing: 10)
        stack(hashing: CGLineCap.allCases) { lineCap in
            AxialLine(axis, style: .red, lineWidth: 30, lineCap: lineCap)
        }
        .frame(length: fixedLength, along: axis)
        .floatingCaption(
            verbatim: axis.displayName.capitalized,
            alignment: .outerBottom, .colorStyle(.green),
            .borderWidth(2), .size
        )
    }

    VisibleSpacer()
}


// FIXME: Move to ItemStacks.
extension Layout {

    func callAsFunction<Data, Content>(
        hashing items: Data,
        @ContentBuilder content: @escaping (Data.Element) -> Content
    ) -> some View
    where Data: RandomAccessCollection,
          Data.Element: Hashable,
          Content: View
    {
        self {
            ForEach(hashing: items) { element in
                content(element)
            }
        }
    }

}
