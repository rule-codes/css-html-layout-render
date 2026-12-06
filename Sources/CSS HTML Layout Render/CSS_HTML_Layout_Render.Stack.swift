import Axis
public import CSS_HTML_Rendering
import Geometry
import HTML_Render
public import Layout
import W3C_CSS
import W3C_CSS_Display
import W3C_CSS_Flexbox
public import W3C_CSS_Values
import WHATWG_HTML

extension CSS_HTML_Layout_Render {

    /// A stack rendered as a flex container: a row along the primary axis, a column along the secondary one.
    public struct Stack<Content: WHATWG.HTML.View> {

        /// The stack this view renders.
        public var layout: Layout::Layout<W3C.CSS.Length, CSS_HTML_Layout_Render>.Stack<Content>

        /// The view of `layout`.
        public init(_ layout: Layout::Layout<W3C.CSS.Length, CSS_HTML_Layout_Render>.Stack<Content>) {
            self.layout = layout
        }
    }
}

extension CSS_HTML_Layout_Render.Stack: WHATWG.HTML.View {

    /// A flex container whose children are aligned across its axis and separated by the stack's spacing.
    public var body: some WHATWG.HTML.View {
        let gap: W3C.CSS.Length = layout.spacing.value == .zero ? .zero : layout.spacing.value
        if layout.axis == .primary {
            WHATWG.HTML.ContentDivision.Element { layout.content }
                .css
                .alignItems(W3C.CSS.AlignItems(layout.alignment))
                .display(W3C.CSS.Display.flex)
                .flexDirection(W3C.CSS.FlexDirection.row)
                .maxHeight(W3C.CSS.MaxHeight.percentage(100))
                .columnGap(W3C.CSS.ColumnGap.length(gap))
        } else {
            WHATWG.HTML.ContentDivision.Element { layout.content }
                .css
                .alignItems(W3C.CSS.AlignItems(layout.alignment))
                .display(W3C.CSS.Display.flex)
                .flexDirection(W3C.CSS.FlexDirection.column)
                .maxWidth(W3C.CSS.MaxWidth.percentage(100))
                .rowGap(W3C.CSS.RowGap.length(gap))
        }
    }
}
