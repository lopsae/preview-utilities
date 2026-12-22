//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


extension Alignment {

    /// A guide that marks the center of the view.
    ///
    /// Convenience accessor for `Alignment.center`, to disambiguate from horizontal and vertical
    /// `center` alignments.
    nonisolated
    static var centerCenter: Self { .center }
}


extension HorizontalAlignment {

    /// A guide that marks the horizontal center of the view.
    ///
    /// Convenience accessor for `HorizontalAlignment.center`, to disambiguate from other `center`
    /// alignments.
    nonisolated
    static var horizontalCenter: Self { .center }
}


extension VerticalAlignment {

    /// A guide that marks the vertical center of the view.
    ///
    /// Convenience accessor for `VerticalAlignment.center`, to disambiguate from other `center`
    /// alignments.
    nonisolated
    static var verticalCenter: Self { .center }
}


// MARK: - With Orthogonal


/// Defines access to the axis and orthogonal type for a single axis alignment.
///
/// `HorizontalAlignment` and `VerticalAlignment` conform to this protocol to identify their axis
/// and its orthogonal alignment as an associated type.
public nonisolated
protocol AlignmentWithOrthogonal: Sendable {

    /// Orthogonal alignment to `self`.
    associatedtype OrthogonalAlignment: AlignmentWithOrthogonal, AlignmentWithCenter, Sendable

    /// The axis of the alignment.
    var axis: Axis { get }

    /// Creates an `Alignment` with the given orthogonal alignment.
    /// - Parameter orthogonalAlignment: The orthogonal alignment to use.
    /// - Returns: An `Alignment` composed of `self` and the given orthogonal alignment.
    func alignment(withOrthogonal orthogonalAlignment: OrthogonalAlignment) -> Alignment

    /// The `Alignment` with the center orthogonal alignment.
    ///
    /// Forms an `Alignment` instance using `self` and the centered alignment in the orthogonal
    /// axis. E.g. `HorizontalAlignment.leading.orthogonalCenterAlignment` returns
    /// `Alignment.leading`.
    var orthogonalCenterAlignment: Alignment { get }
}


extension AlignmentWithOrthogonal {

    /// The `Alignment` with `self` and its orthogonal center.
    nonisolated
    public var orthogonalCenterAlignment: Alignment {
        self.alignment(withOrthogonal: .center)
    }

}


nonisolated
extension HorizontalAlignment: AlignmentWithOrthogonal {
    public typealias OrthogonalAlignment = VerticalAlignment
    public var axis: Axis { .horizontal }
    public func alignment(withOrthogonal orthogonalAlignment: OrthogonalAlignment) -> Alignment {
        .init(horizontal: self, vertical: orthogonalAlignment)
    }
}


nonisolated
extension VerticalAlignment: AlignmentWithOrthogonal {
    public typealias OrthogonalAlignment = HorizontalAlignment
    public var axis: Axis { .vertical }
    public func alignment(withOrthogonal orthogonalAlignment: OrthogonalAlignment) -> Alignment {
        .init(horizontal: orthogonalAlignment, vertical: self)
    }
}


// MARK: - With Center


/// Defines a center alignment for an alignment type.
///
/// `HorizontalAlignment` and `VerticalAlignment` conform to this protocol and return their
/// `center` alignment.
public nonisolated
protocol AlignmentWithCenter {

    /// The center alignment of the type.
    static var center: Self { get }

}


nonisolated
extension HorizontalAlignment: AlignmentWithCenter { }


nonisolated
extension VerticalAlignment: AlignmentWithCenter { }


// MARK: - Enums


/// Enumeration of the alignment instances available in ``SwiftUICore/HorizontalAlignment``.
///
/// Allows previews and other consumers to list the alignment options available.
nonisolated
enum HorizontalAlignmentEnum: String, SelfIdentifiable, CaseIterable {

    case leading, center, trailing

    /// Returns the corresponding ``SwiftUI/HorizontalAlignment``.
    var alignment: HorizontalAlignment {
        switch self {
        case .leading:  .leading
        case .center:   .center
        case .trailing: .trailing
        }
    }

    var displayName: String { rawValue }

}


/// Enumeration of the alignment instances available in ``SwiftUI/VerticalAlignment``.
///
/// Allows previews and other consumers to list the alignment options available.
nonisolated
enum VerticalAlignmentEnum: String, SelfIdentifiable, CaseIterable {

    case top, center, bottom
    case firstTextBaseline, lastTextBaseline

    /// Returns the corresponding ``SwiftUI/VerticalAlignment``.
    var alignment: SwiftUI.VerticalAlignment {
        switch self {
        case .top:    .top
        case .center: .center
        case .bottom: .bottom
        case .firstTextBaseline: .firstTextBaseline
        case .lastTextBaseline:  .lastTextBaseline
        }
    }

    var displayName: String {
        switch self {
        case .top, .center, .bottom: rawValue
        case .firstTextBaseline: "first text baseline"
        case .lastTextBaseline:  "last text baseline"
        }
    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: - Previews


#Preview("AlignmentsEnums", traits: .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var horizontalAlignment: HorizontalAlignmentEnum = .center
    @Previewable @State var verticalAlignment: VerticalAlignmentEnum = .center

    Picker(
        "Horizontal",
        selection: $horizontalAlignment,
        selectables: HorizontalAlignmentEnum.allCases,
        elementFormat: .capitalize(property: \.displayName)
    ).pickerStyle(.segmented)

    VStack(alignment: horizontalAlignment.alignment) {
        Text("Lorem ipsum dolor")
        CaptionedRectangle(
            "Fixed Size", color: .indigo, frame: [200, 50],
            traits: .displaySize, .alignment(.topLeading))
        Text("Text with\nmultiple\nlines")
    }
    .floatingCaption("VStack", alignment: .outerBottomTrailing, .colorStyle(.indigo))

    DashedDivider()
        .padding(.vertical)

    Picker(
        "Vertical",
        selection: $verticalAlignment,
        selectables: VerticalAlignmentEnum.allCases,
        elementFormat: .capitalize(property: \.displayName)
    ).pickerStyle(.segmented)

    HStack(alignment: verticalAlignment.alignment) {
        Text("Lorem ipsum dolor")
        CaptionedRectangle(
            "Fixed Size", color: .purple, frame: [100, 150],
            traits: .displaySize, .alignment(.top))
        Text("Text with\nmultiple\nlines")
    }
    .floatingCaption("HStack", alignment: .outerBottomTrailing, .colorStyle(.purple))

    VisibleSpacer()
}
