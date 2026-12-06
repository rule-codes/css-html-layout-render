public import CSS_HTML_Rendering
import Geometry
import HTML_Render
public import Layout
import W3C_CSS
import W3C_CSS_Display
public import W3C_CSS_Values
import WHATWG_HTML

extension CSS_HTML_Layout_Render {

    /// A lazy grid rendered as a CSS grid as wide as its container.
    public struct Grid<Content: WHATWG.HTML.View> {

        /// The lazy grid this view renders.
        public var layout: Layout::Layout<W3C.CSS.Length, CSS_HTML_Layout_Render>.Grid<Content>.Lazy

        /// The view of `layout`.
        public init(_ layout: Layout::Layout<W3C.CSS.Length, CSS_HTML_Layout_Render>.Grid<Content>.Lazy) {
            self.layout = layout
        }
    }
}

extension CSS_HTML_Layout_Render.Grid: WHATWG.HTML.View {

    /// A CSS grid with one `grid-template-columns` rule for its columns and its gaps between rows and between
    /// columns.
    public var body: some WHATWG.HTML.View {
        var template = ""
        Self.template(layout.columns, into: &template)
        return WHATWG.HTML.ContentDivision.Element { layout.content }
            .css
            .width(.percent(100))
            .display(.grid)
            .columnGap(W3C.CSS.ColumnGap.length(layout.spacing.column.underlying))
            .rowGap(W3C.CSS.RowGap.length(layout.spacing.row.underlying))
            .inlineStyle("grid-template-columns", template as Swift.String?)
    }
}

extension CSS_HTML_Layout_Render.Grid {

    /// Writes the value of `grid-template-columns` for `columns` into `output`: every column may shrink to zero, so
    /// content never widens the grid past its container.
    static func template(
        _ columns: Layout::Layout<W3C.CSS.Length, CSS_HTML_Layout_Render>.Grid<Content>.Lazy.Columns,
        into output: inout Swift.String
    ) {
        switch columns {
        case .count(let n):
            output += "repeat(\(n), minmax(0, 1fr))"

        case .fractions(let values):
            for (index, value) in values.enumerated() {
                if index > 0 { output += " " }
                output += "minmax(0, \(value))"
            }

        case .autoFill(let width):
            output += "repeat(auto-fill, minmax(\(width), 1fr))"

        case .autoFit(let width):
            output += "repeat(auto-fit, minmax(\(width), 1fr))"
        }
    }
}
