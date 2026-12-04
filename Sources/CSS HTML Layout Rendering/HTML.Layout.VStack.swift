import CSS_HTML_Rendering
public import W3C_CSS
public import HTML_Rendering
import WHATWG_HTML_Grouping

extension WHATWG.HTML.Layout {
    public struct VStack<Content: WHATWG.HTML.View>: WHATWG.HTML.View {
        public let alignment: W3C.CSS.AlignItems
        public let spacing: W3C.CSS.Length?
        public let content: Content

        public init(
            alignment: W3C.CSS.AlignItems = .stretch,
            spacing: W3C.CSS.Length? = nil,
            @WHATWG.HTML.Builder content: () -> Content
        ) {
            self.alignment = alignment
            self.spacing = spacing
            self.content = content()
        }

    }
}

extension WHATWG.HTML.Layout.VStack: Sendable where Content: Sendable {}

extension WHATWG.HTML.Layout.VStack {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.ContentDivision.Element {
            content
        }
        .css
        .alignItems(alignment)
        .display(W3C.CSS.Display.flex)
        .flexDirection(W3C.CSS.FlexDirection.column)
        .maxWidth(W3C.CSS.MaxWidth.percentage(100))
        .rowGap(W3C.CSS.RowGap.length(spacing == .zero ? .zero : (spacing ?? 1.rem)))
    }
}
