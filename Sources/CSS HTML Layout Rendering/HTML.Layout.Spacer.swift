import CSS_HTML_Rendering
import W3C_CSS
public import HTML_Rendering
import WHATWG_HTML_Grouping

extension WHATWG.HTML.Layout {
    public struct Spacer: WHATWG.HTML.View {
        public init() {}
    }
}

extension WHATWG.HTML.Layout.Spacer: Sendable {}

extension WHATWG.HTML.Layout.Spacer {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.ContentDivision.Element {}
            .css
            .flexGrow(1)
    }
}
