import CSS_HTML_Rendering
public import W3C_CSS
public import HTML_Rendering
import WHATWG_HTML_Grouping

extension WHATWG.HTML.Layout {
    public struct VStack<Content: WHATWG.HTML.View>: WHATWG.HTML.View {
        public let alignment: AlignItems
        public let spacing: W3C_CSS::Length?
        public let content: Content

        public init(
            alignment: AlignItems = .stretch,
            spacing: W3C_CSS::Length? = nil,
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
        .display(Display.flex)
        .flexDirection(FlexDirection.column)
        .maxWidth(MaxWidth.percentage(100))
        .rowGap(RowGap.length(spacing == .zero ? .zero : (spacing ?? 1.rem)))
    }
}
