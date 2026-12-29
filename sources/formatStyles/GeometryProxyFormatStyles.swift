//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


/// Namespace for format styles for `GeometryProxy`.
nonisolated
enum GeometryProxyFormatStyles {}


// MARK: - Size


extension GeometryProxyFormatStyles {

    nonisolated
    struct SizeDebugString: FormatStyle, Sendable {
        let style: Style

        @_documentation(visibility: internal)
        func format(_ value: CGSize) -> String {
            let twoFractionals = FloatingPointFormatStyle<CGFloat>.twoFractionals

            switch style {
            case .size(let labeled):
                let formattedWidth = value.width.formatted(twoFractionals)
                let formattedHeight = value.height.formatted(twoFractionals)
                let componentsString = "\(formattedWidth), \(formattedHeight)"
                return mutate(componentsString, if: labeled, then: { "size: \($0)" } )
            case .width(let labeled):
                let widthString = value.width.formatted(twoFractionals)
                return mutate(widthString, if: labeled, then: { "width: \($0)" } )
            case .height(let labeled):
                let heightString = value.height.formatted(twoFractionals)
                return mutate(heightString, if: labeled, then: { "height: \($0)" } )
            }
        }

        enum Style: Codable, Hashable {
            case size(labeled: Bool)
            case width(labeled: Bool)
            case height(labeled: Bool)
        }

    }

}


extension FormatStyle where Self == GeometryProxyFormatStyles.SizeDebugString {

    nonisolated
    static func sizeDebugString(_ style: Self.Style) -> Self {
        .init(style: style)
    }

}


// MARK: - CornerRadii


extension GeometryProxyFormatStyles {

    nonisolated
    struct ConcentricCornerRadiiDebugString: FormatStyle, Sendable {

        // FUTURE: Possible options this style could take: separator (comma), itemsPerLine,
        // hide zeros, trailingLineSeparator, propertiesOnNewLine, singleLineForZero.
        // FUTURE: Support character grid alignment.

        init() { }

        @_documentation(visibility: internal)
        func format(_ value: RectangleCornerRadii) -> String {
            let twoFractionals = FloatingPointFormatStyle<CGFloat>.twoFractionals
            let tl = value.topLeading    .formatted(twoFractionals)
            let tt = value.topTrailing   .formatted(twoFractionals)
            let bl = value.bottomLeading .formatted(twoFractionals)
            let bt = value.bottomTrailing.formatted(twoFractionals)

            return """
                tl: \(tl), tt: \(tt)
                bl: \(bl), bt: \(bt)
                """
        }

    }

}


extension FormatStyle where Self == GeometryProxyFormatStyles.ConcentricCornerRadiiDebugString {

    nonisolated
    static var concentricRadiiDebugString: Self { .init() }

}


// MARK: - EdgeInsets


extension GeometryProxyFormatStyles {

    nonisolated
    struct EdgeInsetsDebugString: FormatStyle, Sendable {

        @_documentation(visibility: internal)
        func format(_ value: EdgeInsets) -> String {
            let twoFractionals = FloatingPointFormatStyle<CGFloat>.twoFractionals
            let tp = value.top     .formatted(twoFractionals)
            let ld = value.leading .formatted(twoFractionals)
            let bt = value.bottom  .formatted(twoFractionals)
            let tr = value.trailing.formatted(twoFractionals)

            return """
                tp:\(tp), ld:\(ld)
                bt:\(bt), tr:\(tr)
                """
        }

    }

}


extension FormatStyle where Self == GeometryProxyFormatStyles.EdgeInsetsDebugString {

    nonisolated
    static var edgeInsetsDebugString: Self { .init() }

}
