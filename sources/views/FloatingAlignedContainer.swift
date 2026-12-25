//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import SwiftUI


/// View that aligns content to a floating alignment.
///
/// Primary implementation to align any content to a ``FloatingAlignment``.
///
/// The container view expands to the size available, and frames the content to that specific size.
/// When the content resolves to multiple views, each view is individually framed to the container
/// size. The content is then aligned to the specified floating alignment.
///
/// When used inside an `overlay` modifier, the floating content is aligned to the owner view.
struct FloatingAlignedContainer<Content: View>: View {

    let alignment: FloatingAlignment
    // TODO: nil could be unnecessary here, if a view wants default padding they could define it in the content.
    // TODO: Instead of spacing, consider renaming this padding.
    let horizontalSpacing: CGFloat?
    let verticalSpacing: CGFloat?
    let layoutRotation: LayoutRotation
    let content: (FloatingAlignment.ContentAlignments) -> Content


    // MARK: Inits

    init(
        alignment: FloatingAlignment,
        horizontalSpacing: CGFloat? = .zero,
        verticalSpacing: CGFloat? = .zero,
        rotation: LayoutRotation = .identity,
        @ViewBuilder content: @escaping (FloatingAlignment.ContentAlignments) -> Content
    ) {
        self.alignment = alignment
        self.horizontalSpacing = horizontalSpacing
        self.verticalSpacing = verticalSpacing
        self.layoutRotation = rotation
        self.content = content
    }


    init(
        alignment: FloatingAlignment,
        spacing: CGFloat,
        rotation: LayoutRotation = .identity,
        @ViewBuilder content: @escaping (FloatingAlignment.ContentAlignments) -> Content
    ) {
        self.alignment = alignment
        self.horizontalSpacing = spacing
        self.verticalSpacing = spacing
        self.layoutRotation = rotation
        self.content = content
    }


    // MARK: Body

    @_documentation(visibility: internal)
    var body: some View {
        /// Content is framed, for inner alignments it remains in place.
        /// For outer alignments, it is offset into its outer position.
        let frameAlignment = alignment.innerAlignmentForContent.swiftAlignment
        /// Only content is rotated, along with its internal alignments.
        let contentAlignments = alignment.contentAlignments(rotation: layoutRotation)

        GeometryReader(alignment: frameAlignment) { geometry in
            let offset = calculateOffset(geometry: geometry)
            let contentFrame = mutate(
                geometry.size,
                if: layoutRotation.isTransposed,
                then: \.transposed
            )

            ZStack(alignment: contentAlignments.content) {
                content(contentAlignments)
                .frame(size: contentFrame, alignment: contentAlignments.content)
            }
            .multilineTextAlignment(contentAlignments.text)
            .rotateLayout(layoutRotation)
            // Padding provides the space from the edge of the content.
            .padding(.horizontal, horizontalSpacing)
            .padding(.vertical, verticalSpacing)
            .offset(offset)
        } // GeometryReader
    }


    private func calculateOffset(geometry: GeometryProxy) -> CGSize {
        guard let outerAlignment = alignment.outerAlignment else { return .zero }

        let widthOffset: CGFloat = switch outerAlignment {
        case .leading:  -geometry.size.width
        case .trailing: geometry.size.width
        case .top, .bottom: .zero
        }

        let heightOffset: CGFloat = switch outerAlignment {
        case .top:    -geometry.size.height
        case .bottom: geometry.size.height
        case .leading(let outerVerticalAlignment), .trailing(let outerVerticalAlignment):
            switch outerVerticalAlignment {
            case .top, .center, .bottom: .zero
            case .above: -geometry.size.height
            case .under: geometry.size.height
            }
        }

        return .init(width: widthOffset, height: heightOffset)
    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeForcedLayout

    enum ContentOption: String, SelfIdentifiable, CaseIterable {
        case text, vertical, multiline
    }

}


// MARK: - Previews


#Preview("Default", traits: PreviewContent.layout) {
    let content = VStack {
        Text("Sphinx of black quartz,")
        Text("judge my vow")
    }

    FilledRectangle(.teal.gradient.tertiary, size: .square(of: 100))
    .overlay {
        FloatingAlignedContainer(alignment: .center) { _ in
            content
        }
    }

    FilledRectangle(.teal.gradient.tertiary, size: .square(of: 100))
    .overlay {
        FloatingAlignedContainer(alignment: .center) { _ in
            content
            .fixedSize()
        }
    }
}


// MARK: Alignments

// FIXME: Update to use AlignmentPicker.
#Preview("Alignments", traits: .zeroSpacing, .fixedHeaderFooter, PreviewContent.layout) {
    @Previewable @State var isLargeParent: Bool = true
    @Previewable @State var contentOption: PreviewContent.ContentOption = .multiline
    @Previewable @State var horizontalSpacing: Double = 5
    @Previewable @State var verticalSpacing: Double = 5

    @Previewable @State var alignmentKey: FloatingAlignment.Key = .outer
    @Previewable @State var innerHorizontalAlignment: FloatingAlignment.HorizontalAlignment = .center
    @Previewable @State var innerVerticalAlignment: FloatingAlignment.VerticalAlignment = .top

    @Previewable @State var outerMajorAlignment: FloatingAlignment.OuterAlignment.Key = .bottom
    @Previewable @State var outerMinorHorizontalAlignment: FloatingAlignment.HorizontalAlignment = .center
    @Previewable @State var outerMinorVerticalAlignment: FloatingAlignment.OuterVerticalAlignment = .center

    let makeAlignment: () -> FloatingAlignment = {
        switch alignmentKey {
        case .inner:
            return .inner(.init(horizontal: innerHorizontalAlignment, vertical: innerVerticalAlignment))
        case .outer:
            let outerAlignment: FloatingAlignment.OuterAlignment = switch outerMajorAlignment {
            case .top:      .top(     outerMinorHorizontalAlignment)
            case .bottom:   .bottom(  outerMinorHorizontalAlignment)
            case .leading:  .leading( outerMinorVerticalAlignment)
            case .trailing: .trailing(outerMinorVerticalAlignment)
            }
            return .outer(outerAlignment)
        }
    }

    let alignment = makeAlignment()

    VStack {
        Picker("Alignment", selection: $alignmentKey, caseFormat: .rawValueCapitalized())
            .pickerStyle(.segmented)

        switch alignmentKey {
        case .inner:
            Picker("Horizontal Alignment", selection: $innerHorizontalAlignment, caseFormat: .rawValueCapitalized())
                .pickerStyle(.segmented)
            Picker("Vertical Alignment", selection: $innerVerticalAlignment, caseFormat: .rawValueCapitalized())
                .pickerStyle(.segmented)

        case .outer:
            Picker("Outer Major Alignment", selection: $outerMajorAlignment, caseFormat: .rawValueCapitalized())
                .pickerStyle(.segmented)

            switch outerMajorAlignment {
            case .top, .bottom:
                Picker("Horizontal Minor Alignment", selection: $outerMinorHorizontalAlignment, caseFormat: .rawValueCapitalized())
                    .pickerStyle(.segmented)
            case .leading, .trailing:
                Picker("Vertical Minor Alignment", selection: $outerMinorVerticalAlignment, caseFormat: .rawValueCapitalized())
                    .pickerStyle(.segmented)
            }
        }

        DashedDivider()

        Toggle("Large Parent", isOn: $isLargeParent)
        Picker("Content", selection: $contentOption, caseFormat: .rawValueCapitalized())
            .pickerStyle(.segmented)

        DashedDivider()

        Slider.captioned(
            "Horizontal Spacing", value: $horizontalSpacing, in: 0...15,
            currentValueFormat: .fractionLength(2),
            boundsValueFormat: .arithmeticRoundedInteger)
        Slider.captioned(
            "Vertical Spacing", value: $verticalSpacing, in: 0...15,
            currentValueFormat: .fractionLength(2),
            boundsValueFormat: .arithmeticRoundedInteger)

    }
    .padding(.not(.top))

    let floatingContent = FloatingAlignedContainer(
        alignment: alignment,
        horizontalSpacing: horizontalSpacing,
        verticalSpacing: verticalSpacing
    ) { alignments in
        switch contentOption {
        case .text:
            VStack(alignment: alignments.content.horizontal) {
                Text("Sphinx of black quartz")
                Text("judge my vow")
            }
            .foregroundStyle(.secondary)
            .font(.caption.monospaced())
            .fixedSize()
        case .vertical:
            HStack(alignment: alignments.content.vertical) {
                Rectangle().fill(.red)
                    .frame(width: 20, height: 100)
                Rectangle().fill(.red)
                    .frame(width: 20, height: 50)
                Rectangle().fill(.red)
                    .frame(width: 20, height: 250)
            }
        case .multiline:
            VStack(alignment: alignments.content.horizontal) {
                Text("How happy is\nthe blameless vestal's lot!")
                Text("The world forgetting,\nby the world forgot.")
            }
            .foregroundStyle(.secondary)
            .font(.caption.monospaced())
            .fixedSize()
        }
    }

    if isLargeParent {
        VisibleSpacer()
        StarShape(points: 4, concaveVertexRatio: 1)
            .fill(.teal.gradient.secondary)
            .background(.teal.gradient.quinary)
            .frame(squareOf: 200)
            .overlay {
                floatingContent
            }
        VisibleSpacer()
    } else {
        VisibleSpacer()
        Text("Preview text")
            .foregroundStyle(.quaternary)
            .background(.teal.gradient.quinary)
            .monospaced()
            .overlay {
                floatingContent
            }
        VisibleSpacer()
    }

}


// MARK: All Alignments

#Preview("All Alignments", traits: PreviewContent.layout) {
    Rectangle()
    .fill(.teal.gradient.tertiary)
    .frame(size: [200, 300])
    .overlay {
        ForEach(FloatingAlignment.allCases) { alignment in
            FloatingAlignedContainer(alignment: alignment, spacing: 4) { alignments in
                VStack(alignment: alignments.content.horizontal) {
                    Text("black\nquartz")
                        .font(.caption)
                    Image(systemName: "target")
                        .foregroundStyle(.tertiary)
                    Text(alignment.abbreviatedName)
                }
                .debugAlignmentGuide(alignments.content)
            }
        }
    }
}


// MARK: Transpose

#Preview("Transpose", traits: .fixedHeaderFooter) {
    @Previewable @State var rotation: LayoutRotation = .downward

    Picker("Layout Rotation", selection: $rotation, caseString: \.displayName.capitalized)
    .pickerStyle(.segmented)

    VisibleSpacer()

    FilledRectangle(.teal.gradient.tertiary, size: [200, 300])
    .overlay {
        ForEach(FloatingAlignment.allCases) { alignment in
            FloatingAlignedContainer(
                alignment: alignment,
                spacing: 4,
                rotation: rotation
            ) { alignments in
                VStack(alignment: alignments.content.horizontal) {
                    Text("black\nquartz")
                        .font(.caption)
                    Image(systemName: "target")
                        .foregroundStyle(.tertiary)
                    Text(alignment.abbreviatedName)
                }
                .debugAlignmentGuide(alignments.content)
            }
        }
    }

    VisibleSpacer()
}


// MARK: - Experimental


func mutate<Value, Result>(
    _ value: Value,
    if condition: Bool,
    then: KeyPath<Value, Result>,
    else: KeyPath<Value, Result>
) -> Result {
    if condition {
        value[keyPath: then]
    } else {
        value[keyPath: `else`]
    }
}


func mutate<Value>(
    _ value: Value,
    if condition: Bool,
    then: KeyPath<Value, Value> = \.self,
    else: KeyPath<Value, Value> = \.self
) -> Value {
    if condition {
        value[keyPath: then]
    } else {
        value[keyPath: `else`]
    }
}


// FIXME: Add snapshots for transposed options.
