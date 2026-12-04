public import CSS_HTML_Rendering
import Geometry
import HTML_Rendering
public import Layout
import W3C_CSS
import WHATWG_HTML_Grouping

extension Layout.Grid.Lazy: @retroactive Renderer.Document.View
where Scalar == W3C.CSS.Length, Space == CSS.HTML.Layout.Render, Content: WHATWG.HTML.View {}

extension Layout.Grid.Lazy: @retroactive WHATWG.HTML.View
where Scalar == W3C.CSS.Length, Space == CSS.HTML.Layout.Render, Content: WHATWG.HTML.View {

    /// A CSS grid as wide as its container, with one `grid-template-columns` rule for its columns and its gaps
    /// between rows and between columns.
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.ContentDivision.Element { content }
            .css
            .width(.percent(100))
            .display(.grid)
            .columnGap(W3C.CSS.ColumnGap.length(spacing.column.underlying))
            .rowGap(W3C.CSS.RowGap.length(spacing.row.underlying))
            .inlineStyle("grid-template-columns", Self.template(columns) as Swift.String?)
    }

    /// The value of `grid-template-columns` for `columns`: every column may shrink to zero, so content never
    /// widens the grid past its container.
    static func template(_ columns: Columns) -> Swift.String {
        switch columns {
        case .count(let n):
            return "repeat(\(n), minmax(0, 1fr))"

        case .fractions(let values):
            return values.map { "minmax(0, \($0))" }.joined(separator: " ")

        case .autoFill(let width):
            return "repeat(auto-fill, minmax(\(width), 1fr))"

        case .autoFit(let width):
            return "repeat(auto-fit, minmax(\(width), 1fr))"
        }
    }
}
