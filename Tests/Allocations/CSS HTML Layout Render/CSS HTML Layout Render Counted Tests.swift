#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Layout_Render
    import CSS_HTML_Rendering
    import HTML_Render
    import Layout
    import Testing
    import W3C_CSS
    import W3C_CSS_Values

    extension Allocations {
        @Test
        func `Stack and grid layouts`() {
            let stack = CSS_HTML_Layout_Render.horizontal { WHATWG.HTML.Text("a") }
            let grid = CSS_HTML_Layout_Render.grid(columns: .count(3)) { WHATWG.HTML.Text("a") }
            Self.record("CSS_HTML_Layout_Render.vertical(alignment:spacing:content:)", expected: 0) {
                Benchmark.consume(CSS_HTML_Layout_Render.vertical(alignment: .center) { WHATWG.HTML.Text("a") })
            }
            Self.record("CSS_HTML_Layout_Render.horizontal(alignment:spacing:content:)", expected: 0) {
                Benchmark.consume(CSS_HTML_Layout_Render.horizontal(spacing: 0) { WHATWG.HTML.Text("a") })
            }
            Self.record("CSS_HTML_Layout_Render.grid(columns:spacing:content:)", expected: 0) {
                Benchmark.consume(CSS_HTML_Layout_Render.grid(columns: .count(2)) { WHATWG.HTML.Text("a") })
            }
            Self.record("CSS_HTML_Layout_Render.Stack.init(_:)", expected: 0) {
                Benchmark.consume(CSS_HTML_Layout_Render.Stack(stack.layout))
            }
            Self.record("CSS_HTML_Layout_Render.Grid.init(_:)", expected: 0) {
                Benchmark.consume(CSS_HTML_Layout_Render.Grid(grid.layout))
            }
            Self.record("CSS_HTML_Layout_Render.Stack.body", expected: 17) { Benchmark.consume(stack.body) }
            Self.record("CSS_HTML_Layout_Render.Grid.body", expected: 28) { Benchmark.consume(grid.body) }
        }
    }
#endif
