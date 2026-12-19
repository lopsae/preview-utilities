//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


/// Alignment positions for floating content.
///
/// Identifies the alignment positions for floating content over an owner view. Floating content is
/// content overlaid on an owner view and aligned to an edge of its boundaries, either inside or
/// outside. The layout of the owner view is never modified since the content is overlaid, hence the
/// content _floats_ over the owner view.
///
/// @Image(
///     source: "floating-alignment-alignment-examples",
///     alt: "Example floating alignments for inner top leading and outer bottom trailing"
/// ) {
///     Example floating alignments: _Outer Top Leading_ and _Inner Bottom Trailing_.
/// }
///
///
/// ### Inner Alignments
///
/// Inner alignments are composed by a ``FloatingAlignment/HorizontalAlignment`` and a ``FloatingAlignment/VerticalAlignment``.
/// These are intended to work as equivalents of the SwiftUI alignments with the same names, for
/// example aligning content to ``InnerAlignment/topLeading`` would be equivalent to aligning the
/// same content using a `SwiftUICore/Alignment/topLeading`.
///
/// @Image(
///     source: "floating-alignment-inner-alignments",
///     alt: "Illustration of all inner floating alignments."
/// ) {
///     All inner alignments.
/// }
///
/// ### Outer Alignments
///
/// Outer alignments are composed by a major component and a minor component. ``OuterAlignment``
/// defines the major components and identifies the edge to which the content will be primarily
/// aligned: top, leading, bottom, or trailing. The minor component determines the secondary
/// direction along that edge where the content will be aligned.
///
/// Outer alignments with a vertical major (top and bottom) support three minor components: leading,
/// center, and trailing.
///
/// @Image(
///     source: "floating-alignment-outer-with-vertical-major",
///     alt: "Outer floating alignments with a vertical major."
/// ) {
///     Outer floating alignments with a vertical major: top or bottom.
/// }
///
/// Outer alignments with a horizontal major (leading and trailing) support five minor components:
/// above, top, center, bottom, and under.
///
/// @Image(
///     source: "floating-alignment-outer-with-horizontal-major",
///     alt: "Outer floating alignments with a horizontal major."
/// ) {
///     Outer floating alignments with a horizontal major: leading or trailing.
/// }
///
///
/// ### Implementing floating content
///
/// This type only identifies the different positions for floating content. Consumers use this
/// information to align their own content though their own implementation. Each floating alignment
/// provides the appropriate ``ContentAlignments`` for content to align itself to the attached edge.
///
/// Two examples of this implementations are ``DebugGeometryModifier`` and ``FloatingCaptionModifier``.
public nonisolated
enum FloatingAlignment: CaseIterable, SelfIdentifiable, Sendable {

    /// An inner floating alignment.
    case inner(InnerAlignment)

    /// An outer floating alignment.
    case outer(OuterAlignment)

    enum Key: String, CaseIterable, SelfIdentifiable {
        case inner, outer
    }

    var key: Key {
        switch self {
        case .inner: .inner
        case .outer: .outer
        }
    }


    var displayNameComponents: [String] {
        let first = [key.rawValue]
        let rest = switch self {
        case .inner(let innerAlignment): innerAlignment.displayNameComponents
        case .outer(let outerAlignment): outerAlignment.displayNameComponents
        }

        return first + rest
    }


    var displayName:    String { displayNameComponents.joined(separator: .space) }
    var hyphenatedName: String { displayNameComponents.joined(separator: .hyphen) }
    var multilineName:  String { displayNameComponents.joined(separator: .newLine) }

    /// The abbreviated name.
    ///
    /// For example, the abbreviated name of ``outerTop`` is `otc` for `outer-top-center`.
    public var abbreviatedName: String {
        displayNameComponents.map(formatting: .firstCharacter).joined()
    }


    var innerAlignment: InnerAlignment? {
        switch self {
        case .inner(let innerAlignment): innerAlignment
        case .outer: nil
        }
    }

    var outerAlignment: OuterAlignment? {
        switch self {
        case .outer(let outerAlignment): outerAlignment
        case .inner: nil
        }
    }


    /// Alignment for floating content placed through a floating alignment.
    ///
    /// Aligns floating content towards the edge of the owner view where the content is aligned.
    var alignmentForContent: SwiftUI.Alignment {
        switch self {
        case .inner(let innerAlignment): innerAlignment.swiftAlignment
        case .outer(let outerAlignment): outerAlignment.contentAlignment
        }
    }


    // FIXME: Document.
    func alignmentForContent(transpose orientation: TransposeOrientation) -> SwiftUI.Alignment {
        return switch self {
        case .inner(let innerAlignment):
            innerAlignment.transposed(from: orientation).swiftAlignment
        case .outer(let outerAlignment):
            outerAlignment.transposed(from: orientation).contentAlignment
        }
    }


    /// Alignment for text in floating content placed through a floating alignment.
    ///
    /// Aligns text towards the edge of the owner view where the content is aligned.
    var alignmentForText: SwiftUI.TextAlignment {
        switch self {
        case .inner(let innerAlignment):
            return innerAlignment.horizontal.textAlignment
        case .outer(let outerAlignment):
            return outerAlignment.textAlignment
        }
    }


    // FIXME: Document.
    func alignmentForText(transpose orientation: TransposeOrientation) -> SwiftUI.TextAlignment {
        // FIXME: use alignmentForContent directly? Or likely, a transposed func result.
        switch self {
        case .inner(let innerAlignment):
            let innerTransposed = innerAlignment.transposed(from: orientation)
            return innerTransposed.horizontal.textAlignment
        case .outer(let outerAlignment):
            return outerAlignment.transposed(from: orientation).textAlignment
        }
    }


    var contentAlignments: ContentAlignments {
        .init(floatingAlignment: self)
    }


    func contentAlignments(transpose orientation: TransposeOrientation) -> ContentAlignments {
        .init(floatingAlignment: self, transpose: orientation)
    }


    /// Horizontal alignment component of the floating alignment.
    var horizontalComponent: HorizontalAlignment {
        switch self {
        case .inner(let innerAlignment): innerAlignment.horizontal
        case .outer(let outerAlignment): outerAlignment.horizontal
        }
    }


    // MARK: Shorthand functions


    /// Returns an outer floating alignment with the given horizontal major component, centered.
    ///
    /// E.g.: `outer(horizontal: .leading)` returns ``outerLeadingCenter``.
    ///
    /// For ``HorizontalAlignment/center``, defaults to return ``outerTrailingCenter``.
    public static func outer(horizontal: HorizontalAlignment) -> Self {
        switch horizontal {
        case .leading:  .outer(.leadingCenter)
        case .center:   .outer(.trailingCenter)
        case .trailing: .outer(.trailingCenter)
        }
    }


    // MARK: Shorthand properties


    // Inner Top
    public static let innerTopLeading:     Self = .inner(.topLeading)
    public static let innerTopCenter:      Self = .inner(.topCenter)
    public static let innerTopTrailing:    Self = .inner(.topTrailing)
    // Aliases.
    public static let innerTop:            Self = .innerTopCenter
    public static let topLeading:          Self = .innerTopLeading
    public static let top:                 Self = .innerTopCenter
    public static let topTrailing:         Self = .innerTopTrailing

    // Inner Center
    public static let innerLeadingCenter:  Self = .inner(.leadingCenter)
    public static let innerCenter:         Self = .inner(.center)
    public static let innerTrailingCenter: Self = .inner(.trailingCenter)
    // Aliases.
    public static let innerLeading:        Self = .innerLeadingCenter
    public static let innerTrailing:       Self = .innerTrailingCenter
    public static let leading:             Self = .innerLeadingCenter
    public static let center:              Self = .innerCenter
    public static let trailing:            Self = .innerTrailingCenter


    // Inner Bottom
    public static let innerBottomLeading:  Self = .inner(.bottomLeading)
    public static let innerBottomCenter:   Self = .inner(.bottomCenter)
    public static let innerBottomTrailing: Self = .inner(.bottomTrailing)
    // Aliases.
    public static let innerBottom:         Self = .innerBottomCenter
    public static let bottomLeading:       Self = .innerBottomLeading
    public static let bottom:              Self = .innerBottomCenter
    public static let bottomTrailing:      Self = .innerBottomTrailing


    // Outer Top Major
    public static let outerTopLeading:     Self = .outer(.topLeading)
    public static let outerTopCenter:      Self = .outer(.topCenter)
    public static let outerTopTrailing:    Self = .outer(.topTrailing)
    // Aliases.
    public static let outerTop:            Self = .outerTopCenter


    // Outer Bottom Major
    public static let outerBottomLeading:  Self = .outer(.bottomLeading)
    public static let outerBottomCenter:   Self = .outer(.bottomCenter)
    public static let outerBottomTrailing: Self = .outer(.bottomTrailing)
    // Aliases.
    public static let outerBottom:         Self = .outerBottomCenter


    // Outer Leading Major
    public static let outerLeadingAbove:   Self = .outer(.leadingAbove)
    public static let outerLeadingTop:     Self = .outer(.leadingTop)
    public static let outerLeadingCenter:  Self = .outer(.leadingCenter)
    public static let outerLeadingBottom:  Self = .outer(.leadingBottom)
    public static let outerLeadingUnder:   Self = .outer(.leadingUnder)
    // Aliases.
    public static let outerLeading:        Self = .outerLeadingCenter


    // Outer Trailing Major
    public static let outerTrailingAbove:  Self = .outer(.trailingAbove)
    public static let outerTrailingTop:    Self = .outer(.trailingTop)
    public static let outerTrailingCenter: Self = .outer(.trailingCenter)
    public static let outerTrailingBottom: Self = .outer(.trailingBottom)
    public static let outerTrailingUnder:  Self = .outer(.trailingUnder)
    // Aliases.
    public static let outerTrailing:       Self = .outerTrailingCenter


    // MARK: All Cases


    /// All floating alignments.
    public static let allCases: [FloatingAlignment] = {
        let innerCases: [FloatingAlignment] = FloatingAlignment.InnerAlignment.allCases.map {
            .inner($0)
        }
        let outerCases: [FloatingAlignment] = FloatingAlignment.OuterAlignment.allCases.map {
            .outer($0)
        }
        return innerCases + outerCases
    }()


    /// Returns all floating alignment with the given horizontal component.
    public static func allCases(
        withHorizontal horizontalComponent: HorizontalAlignment
    ) -> [FloatingAlignment] {
        allCases.filter { floatingAlignment in
            floatingAlignment.horizontalComponent == horizontalComponent
        }
    }


    /// Returns all floating alignment with the given major component.
    public static func allCases(
        outerWithMajor majorKey: OuterAlignment.Key
    ) -> [FloatingAlignment] {
        allCases.filter { floatingAlignment in
            switch floatingAlignment {
            case .inner: return false
            case .outer(let outerAlignment):
                return outerAlignment.key == majorKey
            }
        }
    }


    /// Returns all floating alignments adjacent to the edge or corner of the given inner alignment.
    ///
    /// Corner inner alignments return the inner alignment itself along all outer alignments
    /// adjacent to that corner. Edge inner alignments return itself and the adjacent outer
    /// alignment. The center inner alignment always returns only itself.
    public static func allCases(adjacentTo innerAlignment: InnerAlignment) -> [FloatingAlignment] {
        let adjacents: [FloatingAlignment.OuterAlignment] = switch innerAlignment {
        case .topLeading:     [.leadingAbove, .topLeading, .leadingTop]
        case .topCenter:      [.topCenter]
        case .topTrailing:    [.trailingAbove, .topTrailing, .trailingTop]
        case .leadingCenter:  [.leadingCenter]
        case .center:         []
        case .trailingCenter: [.trailingCenter]
        case .bottomLeading:  [.leadingUnder, .bottomLeading, .leadingBottom]
        case .bottomCenter:   [.bottomCenter]
        case .bottomTrailing: [.trailingUnder, .bottomTrailing, .trailingBottom]
        default: []
        }

        let outerAdjacents: [FloatingAlignment] = adjacents.map { .outer($0) }
        return [.inner(innerAlignment)] + outerAdjacents
    }

}


// MARK: - InnerAlignment


extension FloatingAlignment {

    /// Alignment positions for inner floating content.
    ///
    /// An inner alignments is composed by a ``FloatingAlignment/HorizontalAlignment`` and a ``FloatingAlignment/VerticalAlignment``.
    /// These are intended to work as equivalents of the SwiftUI alignments with the same names, for
    /// example aligning content to ``InnerAlignment/topLeading`` would be equivalent to aligning
    /// the same content using `SwiftUICore/Alignment/topLeading`.
    ///
    /// @Image(
    ///     source: "floating-alignment-inner-alignments",
    ///     alt: "Illustration of all inner floating alignments."
    /// ) {
    ///     All inner alignments.
    /// }
    ///
    ///
    /// ## Topics
    ///
    /// ### Alignments
    ///
    /// + ``topLeading``
    /// + ``topCenter``
    /// + ``topTrailing``
    ///
    /// + ``leadingCenter``
    /// + ``center``
    /// + ``trailingCenter``
    ///
    /// + ``bottomLeading``
    /// + ``bottomCenter``
    /// + ``bottomTrailing``
    ///
    /// ### Alignment Aliases
    ///
    /// + ``top``
    /// + ``leading``
    /// + ``bottom``
    /// + ``trailing``
    ///
    public nonisolated
    struct InnerAlignment: CaseIterable, SelfIdentifiable, Sendable {

        /// Horizontal component of the alignment.
        let horizontal: HorizontalAlignment
        /// Vertical component of the alignment.
        let vertical: VerticalAlignment


        var displayNameComponents: [String] { [horizontal.displayName, vertical.displayName] }

        var displayName:    String { displayNameComponents.joined(separator: .space) }
        var hyphenatedName: String { displayNameComponents.joined(separator: .hyphen) }
        var multilineName:  String { displayNameComponents.joined(separator: .newLine) }

        var abbreviatedName: String {
            displayNameComponents.map(formatting: .firstCharacter).joined()
        }

        /// The opposite inner alignment.
        var opposite: Self {
            .init(horizontal: horizontal.opposite, vertical: vertical.opposite)
        }

        var swiftAlignment: SwiftUI.Alignment {
            .init(horizontal: horizontal.swiftAlignment, vertical: vertical.swiftAlignment)
        }

        // FIXME: Document.
        // The alignment position which, if transposed, would result in self.
        // Used to provide the content alignments for transposed content.
        // The returned alignment is the alignment that is in the equivalent position to
        // self, before getting transposed.
        // E.g. `topCenter.transposed(.downward)` results in `leadingCenter`, since
        // `leadingCenter` ends in the `topCenter` position when transposed `downward`.
        func transposed(from orientation: TransposeOrientation) -> Self {
            switch orientation {
            case .normal:  return self
            case .inverse: return opposite
            case .downward, .upward:
                if let transposing = orientation.transposing {
                    return transposed(from: transposing)
                }
                // FIXME: This should not happen, can it be enforced?
                // Can orientation have another enum that identifies transposing or nonTransposing?
                return self
            }
        }

        func transposed(from transposing: TransposeOrientation.Transposing) -> Self {
            let transposedToVertical   = horizontal.transposed(from: transposing)
            let transposedToHorizontal = vertical  .transposed(from: transposing)
            return .init(horizontal: transposedToHorizontal, vertical: transposedToVertical)
        }


        // MARK: Shorthand properties
        public static let topLeading:     Self = .init(horizontal: .leading,  vertical: .top)
        public static let topCenter:      Self = .init(horizontal: .center,   vertical: .top)
        public static let topTrailing:    Self = .init(horizontal: .trailing, vertical: .top)
        public static let top:            Self = .topCenter

        public static let leadingCenter:  Self = .init(horizontal: .leading,  vertical: .center)
        public static let center:         Self = .init(horizontal: .center,   vertical: .center)
        public static let trailingCenter: Self = .init(horizontal: .trailing, vertical: .center)
        public static let leading:        Self = .leadingCenter
        public static let trailing:       Self = .trailingCenter

        public static let bottomLeading:  Self = .init(horizontal: .leading,  vertical: .bottom)
        public static let bottomCenter:   Self = .init(horizontal: .center,   vertical: .bottom)
        public static let bottomTrailing: Self = .init(horizontal: .trailing, vertical: .bottom)
        public static let bottom:         Self = .bottomCenter


        /// All inner alignments.
        public static let allCases: [FloatingAlignment.InnerAlignment] = [
            .topLeading, .topCenter, .topTrailing,
            .leadingCenter, .center, .trailingCenter,
            .bottomLeading, .bottomCenter, .bottomTrailing
        ]

    }

}


// MARK: - HorizontalAlignment


extension FloatingAlignment {

    /// Horizontal alignment component of a floating alignment.
    public nonisolated
    enum HorizontalAlignment: String, CaseIterable, SelfIdentifiable, Sendable {
        case leading, center, trailing

        var displayName: String { rawValue }
        var abbreviatedName: String { displayName.formatted(.firstCharacter) }

        /// The opposite horizontal alignment.
        var opposite: Self {
            switch self {
            case .leading:  .trailing
            case .center:   .center
            case .trailing: .leading
            }
        }

        var swiftAlignment: SwiftUI.HorizontalAlignment {
            switch self {
            case .leading:  .leading
            case .center:   .center
            case .trailing: .trailing
            }
        }

        var textAlignment: SwiftUI.TextAlignment {
            switch self {
            case .leading:  .leading
            case .center:   .center
            case .trailing: .trailing
            }
        }

        // FIXME: Document.
        func transposed(from orientation: TransposeOrientation.Transposing) -> VerticalAlignment {
            return switch self {
            case .center: .center
            case .leading:
                switch orientation {
                case .downward: .bottom
                case .upward:   .top
                }
            case .trailing:
                switch orientation {
                case .downward: .top
                case .upward:   .bottom
                }
            }
        }

    }

}


// MARK: - VerticalAlignment


extension FloatingAlignment {

    /// Vertical alignment component of a floating alignment.
    public nonisolated
    enum VerticalAlignment: String, CaseIterable, SelfIdentifiable, Sendable {
        case top, center, bottom

        var displayName: String { rawValue }
        var abbreviatedName: String { displayName.formatted(.firstCharacter) }

        /// The opposite vertical alignment.
        var opposite: Self {
            switch self {
            case .top:    .bottom
            case .center: .center
            case .bottom: .top
            }
        }

        // FIXME: figure out better name, toOuterVertical? outerVertical?
        var outerEquivalent: OuterVerticalAlignment {
            switch self {
            case .top:    .top
            case .center: .center
            case .bottom: .bottom
            }
        }

        var swiftAlignment: SwiftUI.VerticalAlignment {
            switch self {
            case .top:    .top
            case .center: .center
            case .bottom: .bottom
            }
        }

        // FIXME: Document.
        func transposed(from orientation: TransposeOrientation.Transposing) -> HorizontalAlignment {
            return switch self {
            case .center: .center
            case .top:
                switch orientation {
                case .downward: .leading
                case .upward:   .trailing
                }
            case .bottom:
                switch orientation {
                case .downward: .trailing
                case .upward:   .leading
                }
            }
        }
    }

}


// MARK: - OuterAlignment


extension FloatingAlignment {

    /// Alignment positions for outer floating content.
    ///
    /// An outer alignments is composed by a major component and a minor component. ``OuterAlignment``
    /// defines the major components and identifies the edge to which the content will be primarily
    /// aligned: top, leading, bottom, or trailing. The minor component determines the secondary
    /// direction along that edge where the content will be aligned.
    ///
    /// Outer alignments with a vertical major (top and bottom) support three minor components: leading,
    /// center, and trailing.
    ///
    /// ![Outer floating alignments with a vertical major.](floating-alignment-outer-with-vertical-major)
    ///
    /// Outer alignments with a horizontal major (leading and trailing) support five minor components:
    /// above, top, center, bottom, and under.
    ///
    /// ![Outer floating alignments with a horizontal major.](floating-alignment-outer-with-horizontal-major)
    ///
    ///
    /// ## Topics
    ///
    /// ### Alignments
    ///
    /// + ``topLeading``
    /// + ``topCenter``
    /// + ``topTrailing``
    ///
    /// + ``bottomLeading``
    /// + ``bottomCenter``
    /// + ``bottomTrailing``
    ///
    /// + ``leadingAbove``
    /// + ``leadingTop``
    /// + ``leadingCenter``
    /// + ``leadingBottom``
    /// + ``leadingUnder``
    ///
    /// + ``trailingAbove``
    /// + ``trailingTop``
    /// + ``trailingCenter``
    /// + ``trailingBottom``
    /// + ``trailingUnder``
    ///
    /// ### Alignment Aliases
    ///
    /// + ``top``
    /// + ``bottom``
    /// + ``leading``
    /// + ``trailing``
    ///
    public nonisolated
    enum OuterAlignment: CaseIterable, SelfIdentifiable, Sendable {

        /// Outer alignment with a top major component.
        case top(HorizontalAlignment)
        /// Outer alignment with a leading major component.
        case leading(OuterVerticalAlignment)
        /// Outer alignment with a bottom major component.
        case bottom(HorizontalAlignment)
        /// Outer alignment with a trailing major component.
        case trailing(OuterVerticalAlignment)

        /// Identifier of the major component of an outer alignment.
        ///
        /// Enumeration with equivalent cases to each ``FloatingAlignment/OuterAlignment`` case
        /// without its associated value.
        ///
        /// Allows identification of each outer alignment major component (its case) regardless
        /// of its minor component (its associated value).
        public enum Key: String, CaseIterable, SelfIdentifiable, Sendable {
            case top, leading, bottom, trailing

            // FIXME: maybe these could be used instead of swiftHorizonta/swiftVertical.
            var horizontal: HorizontalAlignment {
                switch self {
                case .top, .bottom: .center
                case .leading:  .leading
                case .trailing: .trailing
                }
            }

            var vertical: VerticalAlignment {
                switch self {
                case .leading, .trailing: .center
                case .top:    .top
                case .bottom: .bottom
                }
            }

            var swiftHorizontal: SwiftUI.HorizontalAlignment {
                switch self {
                case .top, .bottom: .center
                case .leading:  .leading
                case .trailing: .trailing
                }
            }

            var swiftVertical: SwiftUI.VerticalAlignment {
                switch self {
                case .leading, .trailing: .center
                case .top:    .top
                case .bottom: .bottom
                }
            }
        }

        var key: Key {
            switch self {
            case .top:      .top
            case .leading:  .leading
            case .bottom:   .bottom
            case .trailing: .trailing
            }
        }

        var oppositeKey: Key {
            switch self.key {
            case .top:      .bottom
            case .leading:  .trailing
            case .bottom:   .top
            case .trailing: .leading
            }
        }

        var displayNameComponents: [String] {
            let majorName = key.rawValue
            let minorName = switch self {
            case .top(let horizontalAlignment), .bottom(let horizontalAlignment):
                horizontalAlignment.displayName
            case .leading(let outerVerticalAlignment), .trailing(let outerVerticalAlignment):
                outerVerticalAlignment.displayName
            }

            return [majorName, minorName]
        }

        var displayName:    String { displayNameComponents.joined(separator: .space) }
        var hyphenatedName: String { displayNameComponents.joined(separator: .hyphen) }
        var multilineName:  String { displayNameComponents.joined(separator: .newLine) }

        var abbreviatedName: String {
            displayNameComponents.map(formatting: .firstCharacter).joined()
        }

        /// The opposite outer alignment.
        var opposite: Self {
            switch self {
            case .top(let horizontal):
                .bottom(horizontal.opposite)
            case .leading(let outerVertical):
                .trailing(outerVertical.opposite)
            case .bottom(let horizontal):
                .top(horizontal.opposite)
            case .trailing(let outerVertical):
                .leading(outerVertical.opposite)
            }
        }

        /// Horizontal alignment component.
        var horizontal: HorizontalAlignment {
            switch self {
            case .top(let horizontalAlignment), .bottom(let horizontalAlignment):
                horizontalAlignment
            case .leading:  .leading
            case .trailing: .trailing
            }
        }

        var outerVerticalComponent: OuterVerticalAlignment? {
            switch self {
            case .top, .bottom: nil
            case .leading(let outerVerticalAlignment), .trailing(let outerVerticalAlignment):
                outerVerticalAlignment
            }
        }

        var contentAlignment: SwiftUI.Alignment {
            switch self {
            case .top(let horizontalAlignment), .bottom(let horizontalAlignment):
                // Same horizontal, opposite vertical, to hug the top/bottom.
                return .init(horizontal: horizontalAlignment.swiftAlignment, vertical: oppositeKey.swiftVertical)
            case .leading(let outerVerticalAlignment), .trailing(let outerVerticalAlignment):
                let vertical: SwiftUI.VerticalAlignment = switch outerVerticalAlignment {
                // Same vertical.
                case .center: .center
                case .top:    .top
                case .bottom: .bottom
                // Opposite verticals, to hug top/bottom from the outside.
                case .above: .bottom
                case .under: .top
                }
                // Opposite horizontal, to hug leading/trailing from the outside.
                return .init(horizontal: oppositeKey.swiftHorizontal, vertical: vertical)
            }
        }


        // FIXME: Figure out name, same as current contentAlignment, but with local InnerAlignment. Delete if unused.
        // FIXME: Could be used to map contentAlignment or swift alignment from this.
        var contentInner: InnerAlignment {
            switch self {
            case .top(let horizontalAlignment), .bottom(let horizontalAlignment):
                // Same horizontal, opposite vertical, to hug the top/bottom.
                return .init(horizontal: horizontalAlignment, vertical: oppositeKey.vertical)
            case .leading(let outerVerticalAlignment), .trailing(let outerVerticalAlignment):
                let vertical: VerticalAlignment = switch outerVerticalAlignment {
                // Same vertical.
                case .center: .center
                case .top:    .top
                case .bottom: .bottom
                // Opposite verticals, to hug top/bottom from the outside.
                case .above: .bottom
                case .under: .top
                }
                // Opposite horizontal, to hug leading/trailing from the outside.
                return .init(horizontal: oppositeKey.horizontal, vertical: vertical)
            }
        }


        var textAlignment: SwiftUI.TextAlignment {
            switch self {
            case .top(let horizontalAlignment), .bottom(let horizontalAlignment):
                horizontalAlignment.textAlignment
            case .leading: .trailing
            case .trailing: .leading
            }
        }


        func transposed(from orientation: TransposeOrientation) -> Self {
            switch orientation {
            case .normal:  return self
            case .inverse: return opposite
            case .downward, .upward:
                if let transposing = orientation.transposing {
                    return transposed(from: transposing)
                }
                // FIXME: This should not happen, can it be enforced?
                // Can orientation have another enum that identifies transposing or nonTransposing?
                return self
            }
        }

        func transposed(from transposing: TransposeOrientation.Transposing) -> Self {
            switch self {
            case .top(let horizontalOfTop):
                let outerVertical = horizontalOfTop.transposed(from: transposing).outerEquivalent
                switch transposing {
                case .downward: return .leading (outerVertical)
                case .upward:   return .trailing(outerVertical)
                }
            case .leading(let verticalOfLeading):
                // This maps only to horizontal, not above/under
                if let transposedHorizontal = verticalOfLeading.transposed(from: transposing) {
                    return switch transposing {
                    case .downward: .bottom(transposedHorizontal)
                    case .upward:   .top   (transposedHorizontal)
                    }
                }
                switch verticalOfLeading {
                case .above:
                    return switch transposing {
                    case .downward: .leading (.under)
                    case .upward:   .trailing(.above)
                    }
                case .top, .center, .bottom: break;
                case .under:
                    return switch transposing {
                    case .downward: .trailing (.under)
                    case .upward:   .leading(.above)
                    }
                }

                // FIXME: should not happen, see if can be fixed with corner enum.
                return .leading(verticalOfLeading)
            case .bottom(let horizontalOfBottom):
                let outerVertical = horizontalOfBottom.transposed(from: transposing).outerEquivalent
                switch transposing {
                case .downward: return .trailing(outerVertical)
                case .upward:   return .leading(outerVertical)
                }
            case .trailing(let verticalOfTrailing):
                // This maps only to horizontal, not above/under
                if let transposedHorizontal = verticalOfTrailing.transposed(from: transposing) {
                    return switch transposing {
                    case .downward: .top(transposedHorizontal)
                    case .upward:   .bottom(transposedHorizontal)
                    }
                }
                switch verticalOfTrailing {
                case .above:
                    return switch transposing {
                    case .downward: .leading (.above)
                    case .upward:   .trailing(.under)
                    }
                case .top, .center, .bottom: break;
                case .under:
                    return switch transposing {
                    case .downward: .trailing(.above)
                    case .upward:   .leading (.under)
                    }
                }

                // FIXME: should not happen, see if can be fixed with corner enum.
                return .trailing(verticalOfTrailing)
            }
        }


        // MARK: Shorthand properties

        public static let topLeading:     Self = .top(.leading)
        public static let topCenter:      Self = .top(.center)
        public static let topTrailing:    Self = .top(.trailing)
        public static let top:            Self = .topCenter

        public static let bottomLeading:  Self = .bottom(.leading)
        public static let bottomCenter:   Self = .bottom(.center)
        public static let bottomTrailing: Self = .bottom(.trailing)
        public static let bottom:         Self = .bottomCenter

        public static let leadingAbove:   Self = .leading(.above)
        public static let leadingTop:     Self = .leading(.top)
        public static let leadingCenter:  Self = .leading(.center)
        public static let leadingBottom:  Self = .leading(.bottom)
        public static let leadingUnder:   Self = .leading(.under)
        public static let leading:        Self = .leadingCenter

        public static let trailingAbove:  Self = .trailing(.above)
        public static let trailingTop:    Self = .trailing(.top)
        public static let trailingCenter: Self = .trailing(.center)
        public static let trailingBottom: Self = .trailing(.bottom)
        public static let trailingUnder:  Self = .trailing(.under)
        public static let trailing:       Self = .trailingCenter


        public static let allCases: [Self] = [
            topLeading, topCenter, topTrailing,
            bottomTrailing, bottomCenter, bottomLeading,
            leadingAbove, leadingTop, leadingCenter, leadingBottom, leadingUnder,
            trailingAbove, trailingTop, trailingCenter, trailingBottom, trailingUnder
        ]

    }

}


// MARK: - OuterVerticalAlignment


extension FloatingAlignment {

    /// Vertical alignment component of an outer floating alignment.
    ///
    /// Vertical alignment component of an outer alignment with a horizontal major component
    /// (leading or trailing).
    ///
    /// Adds `above` and `under` corner alignments to the usual vertical components.
    public nonisolated
    enum OuterVerticalAlignment: String, CaseIterable, SelfIdentifiable, Sendable {
        case above, top, center, bottom, under

        var displayName: String { rawValue }
        var abbreviatedName: String { displayName.formatted(.firstCharacter) }

        /// The opposite outer vertical alignment.
        var opposite: Self {
            switch self {
            case .above:  .under
            case .top:    .bottom
            case .center: .center
            case .bottom: .top
            case .under:  .above
            }
        }

        func transposed(
            from transposing: TransposeOrientation.Transposing
        ) -> HorizontalAlignment? {
            switch transposing {
            case .downward:
                return switch self {
                case .above:   nil
                case .top:    .leading
                case .center: .center
                case .bottom: .trailing
                case .under:   nil
                }
            case .upward:
                return switch self {
                case .above:   nil
                case .top:    .trailing
                case .center: .center
                case .bottom: .leading
                case .under:   nil
                }
            }
        }

        // FIXME: Consider en enum for cornerPositions, that could solve the ifs when transposing outer alignments.
    }

}


extension FloatingAlignment {

    /// Container of alignments that can be applied to content aligned by `FloatingAlignment`.
    ///
    /// Use these alignments to align floating content towards the edge to which the `FloatingAlignment`
    /// is aligned to.
    ///
    /// For example, floating content aligned to ``FloatingAlignment/outerTrailing`` will receive
    /// `SwiftUI/HorizontalAlignment/leading` for its `content` alignment, and `SwiftUI/TextAlignment/leading`
    /// for its `text` alignment. This aligns the floating content towards the trailing edge
    /// of the owner content, from the outside.
    public nonisolated
    struct ContentAlignments {

        let content: SwiftUI.Alignment
        let text: SwiftUI.TextAlignment

        init(floatingAlignment: FloatingAlignment) {
            content = floatingAlignment.alignmentForContent
            text    = floatingAlignment.alignmentForText
        }

        init(
            floatingAlignment: FloatingAlignment,
            transpose orientation: TransposeOrientation
        ) {
            content = floatingAlignment.alignmentForContent(transpose: orientation)
            text    = floatingAlignment.alignmentForText(transpose: orientation)
        }

    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeForcedLayout

}


// MARK: - Previews


// MARK: All Alignments
#Preview("Default", traits: PreviewContent.layout) {
    ForEach(FloatingAlignment.HorizontalAlignment.allCases) { horizontalAlignment in
        DashedDivider()
        Text(horizontalAlignment.displayName, format: .capitalize)
        FilledRectangle(.teal.gradient.secondary, size: .square(of: 100))
        .overlay {
            let alignments = FloatingAlignment.allCases(withHorizontal: horizontalAlignment)
            ForEach(alignments) { alignment in
                FloatingAlignedContainer(alignment: alignment, spacing: 2) { alignments in
                    Text.caption(verbatim:alignment.hyphenatedName).fixedSize()
                    .padding(2)
                    .background(.gray.tertiary)
                }
            }
        }
        .padding(.vertical, 20)
    }

    DashedDivider()
}


// MARK: InnerAdjacents

#Preview("InnerAdjacents") {
    let cellLength: CGFloat = 60
    let spacing: CGFloat = 12
    LazyVGrid(
        columns: .repeating(.fixed(cellLength, spacing: spacing), count: 3),
        alignment: .leading,
        spacing: spacing
    ) {
        ForEach(FloatingAlignment.InnerAlignment.allCases) { innerAlignment in
            FilledRectangle(.gray.tertiary, size: .square(of: cellLength))
            .overlay {
                ForEach(FloatingAlignment.allCases(adjacentTo: innerAlignment)) { alignment in
                    FloatingAlignedContainer(alignment: alignment, spacing: 4) { contentAlignments in
                        FilledRectangle(.teal.gradient.secondary)
                        Text(alignment.abbreviatedName)
                    }
                }
            }
        }
    }
    .fixedSize(horizontal: true, vertical: false)
}


// MARK: Picker
#Preview("Picker", traits: .headerFooter) {
    @Previewable @State var alignment: FloatingAlignment = .bottom
    @Previewable @State var orientation: TransposeOrientation = .downward

    FloatingAlignmentPicker(alignment: $alignment)

    Picker("Transpose Orientation", selection: $orientation, caseString: \.displayName.capitalized)
    .pickerStyle(.segmented)

    DashedDivider()

    FilledRectangle(.teal.gradient.secondary, size: .square(of: 150))
    .overlay {
        FloatingAlignedContainer(
            alignment: alignment,
            spacing: 2,
            transpose: orientation
        ) { alignments in
            Text(verbatim: alignment.multilineName)
            .fixedSize()
            .padding(2)
            .background(.quaternary)
            .debugAlignmentGuide(alignments.content)
        }
    }
    .padding(.vertical, 80)
}


// MARK: SegmentedPickers
#Preview("SegmentedPickers", traits: .headerFooter) {
    @Previewable @State var positionKey: FloatingAlignment.Key = .outer
    @Previewable @State var innerHorizontalAlignment: FloatingAlignment.HorizontalAlignment = .center
    @Previewable @State var innerVerticalAlignment: FloatingAlignment.VerticalAlignment = .top

    @Previewable @State var outerMajorAlignment: FloatingAlignment.OuterAlignment.Key = .top
    @Previewable @State var outerMinorHorizontalAlignment: FloatingAlignment.HorizontalAlignment = .center
    @Previewable @State var outerMinorVerticalAlignment: FloatingAlignment.OuterVerticalAlignment = .center

    PreviewCaption("`FloatingAlignment` selector using segmented `Picker`s.")
        .paragraph("Kept as reference, use `FloatingAlignmentPicker` instead.")

    Group {
        Picker("Position", selection: $positionKey, caseFormat: .rawValueCapitalized())

        switch positionKey {
        case .inner:
            Picker("Horizontal Alignment", selection: $innerHorizontalAlignment, caseFormat: .rawValueCapitalized())
            Picker("Vertical Alignment", selection: $innerVerticalAlignment, caseFormat: .rawValueCapitalized())

        case .outer:
            Picker("Outer Major Alignment", selection: $outerMajorAlignment, caseFormat: .rawValueCapitalized())

            switch outerMajorAlignment {
            case .top, .bottom:
                Picker("Horizontal Minor Alignment", selection: $outerMinorHorizontalAlignment, caseFormat: .rawValueCapitalized())
            case .leading, .trailing:
                Picker("Vertical Minor Alignment", selection: $outerMinorVerticalAlignment, caseFormat: .rawValueCapitalized())
            }
        }
    }
    .pickerStyle(.segmented)

    let alignment: FloatingAlignment = switch positionKey {
    case .inner:
        .inner(.init(horizontal: innerHorizontalAlignment, vertical: innerVerticalAlignment))
    case .outer:
        switch outerMajorAlignment {
        case .top:      .outer(.top(     outerMinorHorizontalAlignment))
        case .bottom:   .outer(.bottom(  outerMinorHorizontalAlignment))
        case .leading:  .outer(.leading( outerMinorVerticalAlignment))
        case .trailing: .outer(.trailing(outerMinorVerticalAlignment))
        }
    }

    FilledRectangle(.teal.gradient.secondary, size: .square(of: 150))
    .overlay {
        FloatingAlignedContainer(alignment: alignment, spacing: 2) { alignments in
            Text(verbatim: alignment.multilineName)
            .fixedSize()
            .padding(2)
            .background(.quaternary)
        }
    }
    .padding(.vertical, 80)
}
