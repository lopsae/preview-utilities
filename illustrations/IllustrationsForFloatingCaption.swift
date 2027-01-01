//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities

import SwiftUI
import Testing


/// Rendering functions for documentation illustrations for `FloatingCaptionModifier`.
///
/// Each test produces an image saved to the package documentation catalog.
///
/// This file MUST NOT have internal access to the `PreviewUtilities` package, since the code in
/// each function is also used in code snippets.
struct IllustrationsForFloatingCaption {

    let storage: IllustrationStorage

    init() throws {
        self.storage = try DocumentationResources.storage(at: "floating-caption")
    }

    @Test func `default`() throws {
        try storage.renderAndStore("floating-caption-default") {
            DocumentationIllustration(sizing: .regular) {
                VStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(.blue.gradient.secondary)
                        .frame(width: 120, height: 40)
                    RoundedRectangle(cornerRadius: 8)
                        .fill(.indigo.gradient.secondary)
                        .frame(width: 120, height: 40)
                        .floatingCaption(
                            "A outer trailing\nfloating caption",
                            alignment: .outerTrailing
                        )
                }
            }
        }
    }


    @Test func traitsExplained() throws {
        try storage.renderAndStore("floating-caption-traits-explained") {
            DocumentationIllustration(sizing: .regular) {
                RoundedRectangle(cornerRadius: 16)
                .fill(.purple.gradient)
                .frame(width: 80, height: 80)
                .floatingCaption(
                    "A **Purple** square\nwith border",
                    alignment: .outerTrailingTop,
                    traits: .height,               // displays the height of the owner view
                    .borderStyle(.blue.secondary), // draws a border over the owner view
                    .borderWidth(2)                // sets the width of the border
                )
            }
        }
    }


    @Test func styleAndBorder() throws {
        try storage.renderAndStore("floating-caption-style-and-border") {
            DocumentationIllustration(sizing: .regular) {
                Circle()
                .fill(.tertiary)
                .frame(width: 80, height: 80)
                .floatingCaption(
                    "A `Circle` Shape",
                    alignment: .outerLeadingBottom,
                    traits: .borderWidth(4),
                    .captionStyle(.purple),
                    .borderStyle(.indigo.tertiary)
                )
            }
        }
    }


    @Test func colorParameter() throws {
        try storage.renderAndStore("floating-caption-color-parameter") {
            DocumentationIllustration(sizing: .regular) {
                Capsule()
                .fill(.tertiary)
                .frame(width: 160, height: 60)
                .floatingCaption(
                    "A `Capsule` Shape",
                    alignment: .outerBottomLeading,
                    color: .indigo,
                    traits: .width, .borderWidth(4)
                )
            }
        }
    }


    @Test func simpleTraits() throws {
        try storage.renderAndStore("floating-caption-simple-traits") {
            DocumentationIllustration(sizing: .regular) {
                RoundedRectangle(cornerRadius: 8)
                .fill(.purple.gradient)
                .frame(width: 80, height: 80)
                .floatingCaption("A Square Rectangle", alignment: .outerLeading, traits: .height)
            }
        }
    }


    @Test func readmeTraits() throws {
        try storage.renderAndStore("floating-caption-readme-traits") {
            DocumentationIllustration(sizing: .regular) {
                Circle()
                .fill(.tertiary)
                .frame(width: 80, height: 80)
                .floatingCaption(
                    "A `Circle` Shape",             // caption localized string
                    alignment: .outerLeadingBottom, // the caption alignment
                    color: .indigo,                 // sets the caption and border color
                    traits: .height,                // displays the height of the owner view
                    .borderWidth(4)                 // sets the border width
                )
            }
        }
    }

}
