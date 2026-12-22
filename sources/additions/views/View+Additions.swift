//
//  Preview Utilities
//  Created by Maic Lopez Saenz.
//


public import GeometryAdditions
public import SwiftUI


// MARK: - Frame Extensions

// FIXME: Rename functions to expanding..., deprecate previous functions.

extension View {

    @inlinable nonisolated
    public func minSizeFrame(alignment: Alignment = .center) -> some View {
        self.frame(minWidth: .zero, minHeight: .zero)
    }

    @inlinable nonisolated
    public func expandingWidthFrame(alignment: Alignment = .center) -> some View {
        self.frame(maxWidth: .infinity, alignment: alignment)
    }

    @inlinable nonisolated
    public func expandingWidthFrame(height: CGFloat, alignment: Alignment = .center) -> some View {
        self.frame(maxWidth: .infinity, alignment: alignment)
            .frame(height: height, alignment: alignment)
    }

    @inlinable nonisolated
    public func expandingHeightFrame(alignment: Alignment = .center) -> some View {
        self.frame(maxHeight: .infinity, alignment: alignment)
    }

    @inlinable nonisolated
    public func expandingHeightFrame(width: CGFloat, alignment: Alignment = .center) -> some View {
        self.frame(maxHeight: .infinity, alignment: alignment)
            .frame(width: width, alignment: alignment)
    }

    @inlinable nonisolated
    public func expandingFrame(alignment: Alignment = .center) -> some View {
        self.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
    }


    @inlinable nonisolated
    public func frame(squareOf length: CGFloat, alignment: Alignment = .center) -> some View {
        self.frame(width: length, height: length, alignment: alignment)
    }


    @inlinable nonisolated
    public func frame(size: CGSize, alignment: Alignment = .center) -> some View {
        self.frame(width: size.width, height: size.height, alignment: alignment)
    }


    @inlinable nonisolated
    public func frame(length: CGFloat, along axis: Axis, alignment: Alignment = .center) -> some View {
        let width  = axis == .horizontal ? length : nil
        let height = axis == .vertical   ? length : nil
        return self.frame(width: width, height: height, alignment: alignment)
    }

    /// Expands the view's width with matching frame and multiline alignment.
    ///
    /// Applies the given multiline text alignment and wraps the view in a horizontally expanding
    /// frame with a matching alignment.
    ///
    /// When applied to `Text` views, allows the text to expand to the available width and remain
    /// aligned when displaying multiple lines.
    ///
    /// - Parameter textAlignment: The text alignment to apply to multiline text, and to the
    ///   expanding frame.
    public func expandingWidthFrame(textAlignment: TextAlignment) -> some View {
        self
        .multilineTextAlignment(textAlignment)
        .expandingWidthFrame(
            alignment: textAlignment.horizontalAlignment.orthogonalCenterAlignment
        )
    }


    // MARK: Deprecated


    @available(*, deprecated, renamed: "expandingWidthFrame")
    @inlinable nonisolated
    public func maxWidthFrame(alignment: Alignment = .center) -> some View {
        self.expandingWidthFrame(alignment: alignment)
    }

    @available(*, deprecated, renamed: "expandingHeightFrame")
    @inlinable nonisolated
    public func maxHeightFrame(alignment: Alignment = .center) -> some View {
        self.expandingHeightFrame(alignment: alignment)
    }

    @available(*, deprecated, renamed: "expandingHeightFrame")
    @inlinable nonisolated
    public func maxHeightFrame(width: CGFloat, alignment: Alignment = .center) -> some View {
        self.frame(maxHeight: .infinity, alignment: alignment)
            .frame(width: width, alignment: alignment)
    }

    @available(*, deprecated, renamed: "expandingFrame")
    @inlinable nonisolated
    public func maxSizeFrame(alignment: Alignment = .center) -> some View {
        self.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
    }

}


// MARK: - Miscelaneous


extension View {

    @inlinable nonisolated
    public func roundedRectangleClip(cornerRadius: CGFloat) -> some View {
        clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }

    @inlinable nonisolated
    public func padding(horizontal: CGFloat, vertical: CGFloat) -> some View {
        self.padding(EdgeInsets(horizontal: horizontal, vertical: vertical))
    }

}


// MARK: - GeometryChange Extensions


extension View {

    /// Adds an action to be performed when a geometry property changes.
    ///
    /// Convenience function for `View.onGeometryChange(for:of:action:)` that infers the type of
    /// the observed value from a given `keypath`.
    ///
    /// This function propagates ALL changes of the observed property to `action`. Use with caution.
    @inlinable
    public func onGeometryChange<Property>(
        keyPath: KeyPath<GeometryProxy, Property> & Sendable,
        action: @escaping (_ newValue: Property) -> Void
    ) -> some View
    where Property : Equatable & Sendable
    {
        self.onGeometryChange(for: Property.self, of: { $0[keyPath: keyPath] }, action: action)
    }


    /// Updates a binding when a geometry property changes.
    ///
    /// Convenience function for `View.onGeometryChange(for:of:action:)` that infers the type of
    /// the observed value from a given `keypath` and updates a binding directly.
    ///
    /// This function propagates ALL changes of the observed property to `binding`. Use with caution.
    @inlinable
    public func onGeometryChange<Property>(
        keyPath: KeyPath<GeometryProxy, Property> & Sendable,
        binding: Binding<Property>,
    ) -> some View
    where Property: Equatable & Sendable
    {
        self.onGeometryChange(
            keyPath: keyPath,
            action: { binding.wrappedValue = $0 }
        )
    }


    /// Adds an action to be performed when a value, created from a geometry property, changes.
    ///
    /// Convenience function for `View.onGeometryChange(for:of:action:)` that infers the type of
    /// the observed value from a given `keypath`.
    @inlinable
    public func onGeometryChange<Property, Result>(
        keyPath: KeyPath<GeometryProxy, Property> & Sendable,
        transform: @Sendable @escaping (Property) -> Result,
        action: @escaping (_ newValue: Result) -> Void
    ) -> some View
    where
        Property: Sendable,
        Result: Equatable & Sendable
    {
        self.onGeometryChange(for: Result.self, of: { geometryProxy in
            let value = geometryProxy[keyPath: keyPath]
            let result = transform(value)
            return result
        }, action: action)
    }


    /// Updates a binding when a value, created from a geometry property, changes.
    ///
    /// Convenience function for `View.onGeometryChange(for:of:action:)` that infers the type of
    /// the observed value from a given `keypath` and updates a binding directly.
    @inlinable
    public func onGeometryChange<Property, Result>(
        keyPath: KeyPath<GeometryProxy, Property> & Sendable,
        binding: Binding<Result>,
        transform: @Sendable @escaping (Property) -> Result
    ) -> some View
    where
        Property: Sendable,
        Result: Equatable & Sendable
    {
        self.onGeometryChange(
            keyPath: keyPath,
            transform: transform,
            action: { binding.wrappedValue = $0 }
        )
    }

}


// MARK: - PreviewContent


@MainActor
private struct PreviewContent {

    static let layout: PreviewTrait<Preview.ViewTraits> = .iPhoneProSizeLayout

}


// MARK: - Previews


#Preview("ExpandingWidthText", traits: .spacing(8), .fixedHeaderFooter, PreviewContent.layout) {
    Text("Single Line Default")
    .expandingWidthFrame()

    DashedDivider()

    Text("Multiline text\nwith default alignment")
    .expandingWidthFrame()

    DashedDivider()

    Text("Single Line Leading")
    .expandingWidthFrame(textAlignment: .leading)

    DashedDivider()

    Text("Single Line Trailing")
    .expandingWidthFrame(textAlignment: .trailing)

    DashedDivider()

    Text("Multiline text\nwith leading alignment")
    .expandingWidthFrame(textAlignment: .leading)

    DashedDivider()

    Text("Multiline text\nwith center alignment")
    .expandingWidthFrame(textAlignment: .center)

    DashedDivider()

    Text("Multiline text\nwith trailing alignment")
    .expandingWidthFrame(textAlignment: .trailing)

    VisibleSpacer()
}


#Preview("OnGeometryAction", traits: .fixedHeader) {
    @Previewable @State var fixedWidth: CGFloat = 100
    @Previewable @State var observedWidth: CGFloat = .zero
    @Previewable @State var transformedWidth: CGFloat = .zero
    @Previewable @State var changeCounter: Int = .zero

    Slider.captioned(
        "Fixed Width", value: $fixedWidth, in: 10...200,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger
    )

    CaptionedRectangle("Observed\nContent", color: .pink, frame: [fixedWidth, 100], traits: .displayWidth)
    .onGeometryChange(keyPath: \.size.width) { newWidth in
        observedWidth = newWidth
    }
    .onGeometryChange(keyPath: \.size.width) { newWidth in
        (newWidth / 50).rounded() * 50
    } action: { newValue in
        transformedWidth = newValue
        changeCounter += 1
    }

    Text("""
        Observed:    \(twoFractionals: observedWidth)
        Transformed: \(twoFractionals: transformedWidth)
        Counter:     \(changeCounter.description)
        """
    ).monospaced()
}


#Preview("OnGeometryBinding", traits: .fixedHeader) {
    @Previewable @State var fixedWidth: CGFloat = 100
    @Previewable @State var bindedWidth: CGFloat = 100
    @Previewable @State var transformedWidth: CGFloat = .zero
    @Previewable @State var changeCounter: Int = .zero

    Slider.captioned(
        "Fixed Width", value: $fixedWidth, in: 10...200,
        currentValueFormat: .twoFractionals,
        boundsValueFormat: .arithmeticRoundedInteger)

    let transformBinding = $transformedWidth.afterSetOnMainActor { _ in
        changeCounter += 1
    }

    CaptionedRectangle("Observed\nContent", color: .pink, frame: [fixedWidth, 100], traits: .displayWidth)
    .onGeometryChange(keyPath: \.size.width, binding: $bindedWidth)
    .onGeometryChange(keyPath: \.size.width, binding: transformBinding) { newWidth in
        (newWidth / 50).rounded() * 50
    }

    VStack(alignment: .leading) {
        Text("Binded:      \(twoFractionals: bindedWidth)")
        Text("Transformed: \(twoFractionals: transformedWidth)")
        Text("Counter:     \(changeCounter.description)")
    }
    .monospaced()
    .contentTransition(.numericText(value: bindedWidth))
    .animation(.default.speed(2), value: bindedWidth)
}
