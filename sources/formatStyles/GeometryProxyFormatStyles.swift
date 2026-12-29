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
        let components: Components
        let isLabeled: Bool

        @_documentation(visibility: internal)
        func format(_ value: CGSize) -> String {
            let twoFractionals = FloatingPointFormatStyle<CGFloat>.twoFractionals
            let componentsString: String

            switch components {
            case .size:
                let formattedWidth = value.width.formatted(twoFractionals)
                let formattedHeight = value.height.formatted(twoFractionals)
                componentsString = "\(formattedWidth), \(formattedHeight)"
            case .width:
                componentsString = value.width.formatted(twoFractionals)
            case .height:
                componentsString = value.height.formatted(twoFractionals)
            default:
                componentsString = .empty
            }

            guard isLabeled else {
                return componentsString
            }

            return switch components {
            case .size:   "size: \(componentsString)"
            case .width:  "width: \(componentsString)"
            case .height: "height: \(componentsString)"
            default:      .empty
            }
        }

        // FIXME: Redo as enum: width/height/size. so that there is no empty option.
        nonisolated
        struct Components: OptionSet, IdentifiableShift, Codable, Hashable, Sendable {
            public let rawValue: Int

            enum Shift: Int, CaseIterable, SelfIdentifiable {
                case width = 0,
                     height
            }

            static let empty:                 Self = .init(rawValue: .zero)
            static let width:                 Self = .init(shift: .width)
            static let height:                Self = .init(shift: .height)

            static let size: Self = [.width, .height]
        }

    }

}


extension FormatStyle where Self == GeometryProxyFormatStyles.SizeDebugString {

    nonisolated
    static func sizeDebugString(components: Self.Components, isLabeled: Bool) -> Self {
        .init(components: components, isLabeled: isLabeled)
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
