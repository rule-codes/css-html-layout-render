import Axis
import CSS_HTML_Rendering
public import W3C_CSS
import Geometry
public import HTML_Rendering
public import Layout
import WHATWG_HTML_Grouping

public typealias LayoutRaw = Layout

extension LayoutRaw<W3C.CSS.Length, CSSSpace>.Stack: @retroactive Renderer.Document.View
where Content: WHATWG.HTML.View {}

extension LayoutRaw<W3C.CSS.Length, CSSSpace>.Stack: @retroactive WHATWG.HTML.View
where Content: WHATWG.HTML.View {
    public var body: some WHATWG.HTML.View {
        if axis == .primary {

            WHATWG.HTML.ContentDivision.Element { content }
                .css
                .alignItems(alignment.cssAlignItems)
                .display(W3C.CSS.Display.flex)
                .flexDirection(W3C.CSS.FlexDirection.row)
                .columnGap(W3C.CSS.ColumnGap.length(spacing.value))
        } else {

            WHATWG.HTML.ContentDivision.Element { content }
                .css
                .alignItems(alignment.cssAlignItems)
                .display(W3C.CSS.Display.flex)
                .flexDirection(W3C.CSS.FlexDirection.column)
                .rowGap(W3C.CSS.RowGap.length(spacing.value))
        }
    }
}

extension Cross.Alignment {

    var cssAlignItems: W3C.CSS.AlignItems {
        switch self {
        case .leading: .flexStart
        case .center: .center
        case .trailing: .flexEnd
        case .fill: .stretch
        }
    }
}
