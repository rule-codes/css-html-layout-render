import CSS_HTML_Rendering
public import W3C_CSS
public import HTML_Rendering
import WHATWG_HTML_Grouping

extension WHATWG.HTML.Layout {
    public struct HStack<Content: WHATWG.HTML.View>: WHATWG.HTML.View {
        public let alignment: VerticalAlign
        public let spacing: W3C_CSS::Length?
        public let content: Content

        public init(
            alignment: VerticalAlign = .middle,
            spacing: W3C_CSS::Length? = nil,
            @WHATWG.HTML.Builder content: () -> Content
        ) {
            self.alignment = alignment
            self.spacing = spacing
            self.content = content()
        }

    }
}

extension WHATWG.HTML.Layout.HStack: Sendable where Content: Sendable {}

extension WHATWG.HTML.Layout.HStack {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.ContentDivision.Element { content }
            .css
            .alignItems(AlignItems.stretch)
            .verticalAlign(alignment)
            .display(Display.flex)
            .flexDirection(FlexDirection.row)
            .maxHeight(MaxHeight.percentage(100))
            .columnGap(ColumnGap.length(spacing == 0 ? .zero : spacing ?? 1.rem))
    }
}
