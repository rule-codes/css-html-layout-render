import CSS_HTML_Layout_Rendering
import W3C_CSS
import Dictionary_Ordered
import Dictionary_Ordered_Core
import HTML_Rendering
import Layout
import Testing

enum `HTML.Layout.Grid.Lazy Tests` {}

extension `HTML.Layout.Grid.Lazy Tests` {
    @Suite
    struct `Responsive columns` {
        private static func css(_ document: some WHATWG.HTML.View) throws -> String {
            String(try String(WHATWG.HTML.Document { document }).filter { $0 != " " })
        }

        private static func grid<Content: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> Content
        ) -> WHATWG.HTML.Layout.Grid.Lazy<Content> {
            var breakpoints = WHATWG.HTML.Layout.Grid.Lazy<Content>.Breakpoints()
            breakpoints.set(
                nil as W3C_CSS::Media?,
                WHATWG.HTML.Layout.Grid.Lazy<Content>.Columns.count(1)
            )
            breakpoints.set(
                W3C_CSS::Media.desktop as W3C_CSS::Media?,
                WHATWG.HTML.Layout.Grid.Lazy<Content>.Columns.count(3)
            )
            return WHATWG.HTML.Layout.Grid.Lazy(columns: breakpoints, content: content)
        }

        private static func emptyGrid<Content: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> Content
        ) -> WHATWG.HTML.Layout.Grid.Lazy<Content> {
            WHATWG.HTML.Layout.Grid.Lazy(
                columns: WHATWG.HTML.Layout.Grid.Lazy<Content>.Breakpoints(),
                content: content
            )
        }

        @Test
        func `every breakpoint renders its own column template`() throws {
            let css = try Self.css(Self.grid { WHATWG.HTML.Layout.Spacer() })
            #expect(css.contains("grid-template-columns:repeat(1,minmax(0,1fr))"), "\(css)")
            #expect(css.contains("@mediaonlyscreenand(min-width:832px)"), "\(css)")
            #expect(css.contains("grid-template-columns:repeat(3,minmax(0,1fr))"), "\(css)")
        }

        @Test
        func `empty breakpoints render one column`() throws {
            let css = try Self.css(Self.emptyGrid { WHATWG.HTML.Layout.Spacer() })
            #expect(css.contains("grid-template-columns:repeat(1,minmax(0,1fr))"), "\(css)")
        }
    }
}
