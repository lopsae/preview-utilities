//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


extension DebugGeometryModifier {

    /// Container of specialized illustrations for ``DebugGeometryModifier``.
    enum Illustrations {}

}


extension DebugGeometryModifier.Illustrations {

    /// Card illustration for <doc:debug-geometry-api>.
    static var card: DocumentationIllustration {
        DocumentationIllustration(sizing: .card.half, alignment: .topLeading, drawsBorder: false) {
            Capsule()
            .fill(.gray.gradient.secondary)
            .frame(width: 320, height: 180)
            .debugGeometry(.bordersWidth(10))
            .safeAreaInset(edge: .top, spacing: .zero) {
                ClearRectangle().frame(squareOf: 40)
            }
            .safeAreaInset(edge: .leading, spacing: .zero) {
                ClearRectangle().frame(squareOf: 50)
            }
            .offset(x: 50, y: 40)
        } // DocumentationIllustration
    }


    /// Illustration of the components of the `debugGeometry`.
    static var components: DocumentationIllustration {
        DocumentationIllustration(height: 200) {
            Capsule()
            .fill(.gray.secondary)
            .frame(width: 140, height: 60)
            .debugGeometry(.caption("A `Capsule` shape"), .size, .alignment(.outerTop))
            .caliperLabel(
                "Outer stroke\nin blue", from: .trailing,
                span: 60, stem: 20, spacing: 8
            )
            .caliperLabel(
                "Safe area inset\nin green", from: .trailing,
                span: 30, stem: 20, alignment: .outerTrailingUnder,
                spacing: 8, across: 4
            )
            .caliperLabel(
                "Inner stroke\nin red", from: .leading,
                span: 60 - 16, stem: 20, alignment: .innerTrailing,
                spacing: 8
            )
            .caliperLabel(
                "Origin point", from: .leading,
                span: 9, stem: 20, alignment: .outerLeadingTop,
                spacing: 8, across: -4
            )
            .caliperLabel(
                "Debug caption", from: .leading,
                span: 25, stem: 20, alignment: .outerLeadingAbove,
                spacing: 8, across: 8
            )
            .safeAreaInset(edge: .bottom, spacing: .zero) {
                ClearRectangle(size: .square(of: 34))
            }
            .expandingFrame(alignment: .bottom)
            .offset(y: -34)
        } // DocumentationIllustration
    }

    /// Illustration of the container shape treatment of the `debugGeometry`.
    static var containerShape: DocumentationIllustration {
        DocumentationIllustration(sizing: .regular) {
            Text("Content")
                .font(.largeTitle)
                .padding(8)
                .debugGeometry()
                .background {
                    ConcentricRectangle()
                    .stroke(.tertiary, style: .dashed(width: 2, dashRatio: 3, spaceRatio: 3, cap: .round))
                    .floatingCaption("Container Shape", alignment: .outerBottom)
                    .padding(-16)
                }
                .containerShape(.roundedRect(leading: 0, trailing: 20))
        } // DocumentationIllustration
    }
}


// MARK: Previews


#Preview("card", traits: .docsIllustration) {
    DebugGeometryModifier.Illustrations.card
}


#Preview("components", traits: .docsIllustration) {
    DebugGeometryModifier.Illustrations.components
}


#Preview("containerShape", traits: .docsIllustration) {
    DebugGeometryModifier.Illustrations.containerShape
}
