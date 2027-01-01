Release Notes
=============

v0.5.3 - CaptionedRectangle Traits
----------------------------------
In Development
+ Publicized `TransposedLayout` and add `View/rotateLayout(_:)`.
+ Publicized `Pathable`, and updated `Path` to implement `Pathable`.
+ Added `Framing`.
+ Added `View/overlayPath(fill:stroke:strokeStyle:pathMutator:)`.
+ Updated `FloatingAlignedContainer` to use `ZStack` as its internal layout.
+ Updated `CaptionedRectangle` api:
    + Renamed from `CaptionRectangle`.
    + Added initializers with verbatim string caption and `Framing` parameters.
    + Added support for rotated caption with trait `CaptionedRectangleTrait.rotation(:_)`.
    + Deprecated previous initializers.
    + Renamed geometry traits to `displayWidth`, `displayHeight`, and `displaySize`.
+ Updated `FloatingCaptionModifier` api:
    + Added `Trait.strokeStyle(_:)`.
    + Added support for stroke styles with `Trait.shortDashBorder`, `dashBorder`, and `dividerDashBorder(_:)`.
    + Added support for rotated caption with `Trait.rotation(:_)`.
    + Updated `View/floatingCaption` with a `color` parameter.
    + Deprecated `View/floatingCaption` functions with an unlabeled `traits` parameter
    + Added matching `View/floatingCaption` overloads with a labeled `traits` parameter.
+ Renamed `View/scaledLayout(_:)` to `scaleLayout(_:)`.
+ Renamed `StrokeStyle/dashed(width:dash:space:cap:)` to `dashed(width:dashRatio:spaceRatio:cap:)`.
+ Deprecated `View/maxWidthFrame(alignment:)`, `View/maxHeightFrame(alignment:)`, `View/maxHeightFrame(width:alignment:)`, and `View/maxSizeFrame(alignment:)`.



v0.5.2 - Debug Corner Radii & UniformSizeSymbol
-----------------------------------------------
Released 2026 December 13th.
+ Added support to print and visualize `concentricCornerRadii` with `DebugGeometryModifier`.
+ Publicized `DebugGeometryModifier.Configuration.GeometryProperties`
+ Publicized `IdentifiableShift`.
+ Publicized `StrokeStyle.dividerDash` and `StrokeStyle.dashed`.
+ Publicized `AxialLine`.
+ Publicized `Edge/axis`.
+ Updated `DebugGeometryModifier.Configuration.GeometryProperties` to implement `IdentifiableShift`.
+ Updated `FloatingAlignedContainer` to apply `multilineTextAlignment` to its content.
+ Added `Paths.arrow`.
+ Moved `Path(crosshair:)` to `Paths.crosshair`.
+ Added `PathShape`.
+ Added `FilledRectangle`.
+ Added `PopCapsule` and `SymbolToggle`.
+ Added `PopCapsuleButtonStyle`, `PopCapsuleIconButtonStyle`, and `PopCapsuleIconLabelStyle`. 
+ Added `UniformSizeSymbol`.
+ Added `AnimationPlayback`.
+ Added `ViewTemplate`.
+ Added `ScaledLayout`, `RoundedPositionLayout`, and `CeilingSizeLayout`.
+ Added `FloatingPointFormatStyle.twoFractionals`.
+ Added `FloatingAlignmentPicker`.
+ Added `GeometryProxyFormatStyles` containing `ConcentricCornerRadiiDebugString` and `EdgeInsetsDebugString`.
+ Added `DebugGeometryModifier.Configuration.Trait/mutate` case.
+ Added `Edge/opposite`, `rotated`, and `counterRotated`.
+ Added `UniformSizeSymbolLabelStyle` and `LabelStyle.uniformIcon`.
+ Added `RoundCheckmarkToggleStyle` and `ToggleStyle.roundCheckmark`.
+ Added `Button.init(_:icon:)` and `Label.init(_:icon:)`.
+ Added `FormatStyle/then(_:)`, and `FormatStyle/capitalized`.
+ Added `String.newLine` and `tab`.
+ Added `AnyShapeStyle.if(_:then:else:)`.
+ Added `AnyLayout.stack(along:spacing:)`.
+ Added `Layout/callAsFunction(hashing:content:)`.
+ Added `SimulatorEnvironment`.
+ For `DebugGeometryModifier.Configuration`:
    + Updated `areBordersEnabled` to `innerBorderVisibility` and `outerBorderVisibility`.
    + Updated `bordersWidth` to `innerBorderWidth` and `outerBorderWidth`.
    + Added `innerBorderStyle` and `outerBorderStyle`.
    + Added `safeAreasVisibility` and `safeAreasStyle`.
+ For `DebugGeometryModifier.Configuration.Trait`:
    + Added `hideInnerBorder`, `innerBorderWidth(_:)`, `innerBorderStyle(_:)`.
    + Added `hideOuterBorder`, `outerBorderWidth(_:)`, `outerBorderStyle(_:)`.
    + Added `ignoreConcentricCorners`, `followConcentricCorners`.
    + Added `hideSafeAreas`, `safeAreasStyle(_:)`.
    + Updated `hairline` to update only borders widths.
    + Updated `noBorder` to update only borders visibility.
+ Updated `DebugGeometryModifier.Configuration.GeometryProperties` to implement `IdentifiableShift`.



v0.5.1 - Alignment Parameter for Floating Caption
-------------------------------------------------
Released 2026 October 30th.
+ Added convenience initializers for `Path` to draw rectangles and crosshairs.
+ Added `alignment` parameter to `View/floatingCaption` functions.
+ Added `CaptionRectangleTrait`.
+ Added experimental `HorizontalRelativeAlignment`.
+ Publicized static properties of `String` for common strings, like `empty` and `space`.
+ Publicized additions to `Text.Layout`.
+ Removed `ZeroSpacingPreviewModifier` and `PaddingSpacingPreviewModifier`.
+ Removed deprecated `BidirectionalCollection/beforeEndIndex`.
+ Renamed `AlignmentWithDefault` to `AlignmentWithCenter`.
+ Renamed function `VStack/maxWidth` to `expandingWidth`.



v0.5.0 - Rename to DebugGeometry
--------------------------------
Released 2026 October 18th.
+ Renamed `DebugOverlayModifier` to `DebugGeometryModifier`.
+ Renamed `Defaults` to `SpacingDefaults`.



v0.4.2 - GeometryAdditions & InternalImportsByDefault
-----------------------------------------------------
Released 2026 September 22nd.
+ Moved additions for `CGPoint`, `CGSize`, `CGRect`, `EdgeInsets`, and `UIEdgeInsets` into a separate `GeometryAdditions` package.
+ Enabled `InternalImportsByDefault` package upcoming feature.
+ Added `SheetPreview`.
+ Added `DebugTextRendered` and `HighlightTextRenderer`.
+ Added `Segment`.
+ Fixed new isolation conformances for `Shape` in iOS and macOS 27.
+ Removed Alignment Guide inset and outset functions.



v0.4.1 - DebugAlignmentGuideModifier & EdgeGraticuleModifier
------------------------------------------------------------
Released 2026 August 20th.

+ Added `DebugAlignmentGuideModifier` and associated `View` extension functions.
+ Added `DebugAxisAlignmentGuideModifier` and associated `View` extension functions.
+ Added `EdgeGraticuleModifier` and associated `View` extension functions.
+ Added `EdgeGraticule` shape.
+ Added `ConfigurationTrait`, `ConfigurationModifier`, and related types.
+ Added Snapshot testing for several views and modifiers.
+ Added `PrettyMesh` with several ready-to-use meshes and preview editor.
+ Added `DocumentationIllustration.Background`.
+ Added testing through `SnapshotTesting`.
+ Documentation is now generated under a version folder.



v0.4.0 - Second batch of Documentation
--------------------------------------
Released 2026 June 21st.

+ Migrated docs deployment to GitHub actions.
+ Second batch of documentation.
+ Added docs for `FormatStyle` implementations and extensions.
+ Reorganized docs into api-collections.
+ Added `DocumentationIllustration`
+ Added `IllustrationRenderer`
+ Added `IllustrationStorage`



v0.3.1 - Documentation Catalog
------------------------------
Released 2026 May 25th.

+ Added the initial batch of documentation for the project
+ Updated readme to feature utilities and documentation.
+ Added MIT License.



v0.3.0 - Initial tagged release
-------------------------------
Released 2026 April 28th. 

+ First bulk of utilities and extensions.
+ Catch-all for utilities that will eventually be moved to their own packages.
