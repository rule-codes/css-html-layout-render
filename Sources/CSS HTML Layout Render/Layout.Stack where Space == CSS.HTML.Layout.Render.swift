import Axis
public import CSS_HTML_Rendering
import Geometry
import HTML_Rendering
public import Layout
import W3C_CSS
import WHATWG_HTML_Grouping

extension Layout.Stack: @retroactive Renderer.Document.View
where Scalar == W3C.CSS.Length, Space == CSS.HTML.Layout.Render, Content: WHATWG.HTML.View {}

extension Layout.Stack: @retroactive WHATWG.HTML.View
where Scalar == W3C.CSS.Length, Space == CSS.HTML.Layout.Render, Content: WHATWG.HTML.View {

    /// A flex container: a row along the primary axis, a column along the secondary one, its children aligned
    /// across that axis and separated by the stack's spacing.
    public var body: some WHATWG.HTML.View {
        let gap: W3C.CSS.Length = spacing.value == .zero ? .zero : spacing.value
        if axis == .primary {
            WHATWG.HTML.ContentDivision.Element { content }
                .css
                .alignItems(W3C.CSS.AlignItems(alignment))
                .display(W3C.CSS.Display.flex)
                .flexDirection(W3C.CSS.FlexDirection.row)
                .maxHeight(W3C.CSS.MaxHeight.percentage(100))
                .columnGap(W3C.CSS.ColumnGap.length(gap))
        } else {
            WHATWG.HTML.ContentDivision.Element { content }
                .css
                .alignItems(W3C.CSS.AlignItems(alignment))
                .display(W3C.CSS.Display.flex)
                .flexDirection(W3C.CSS.FlexDirection.column)
                .maxWidth(W3C.CSS.MaxWidth.percentage(100))
                .rowGap(W3C.CSS.RowGap.length(gap))
        }
    }
}
