import Axis
public import CSS_HTML_Rendering
import Geometry
import HTML_Render
public import Layout
import W3C_CSS
public import W3C_CSS_Values
import WHATWG_HTML

public enum CSS_HTML_Layout_Render {}

extension CSS_HTML_Layout_Render {

    public static func vertical<Content: WHATWG.HTML.View>(
        alignment: Layout.Cross.Alignment = .fill,
        spacing: W3C.CSS.Length = .rem(1),
        @WHATWG.HTML.Builder content: () -> Content
    ) -> Stack<Content> {
        Stack(.init(axis: .secondary, spacing: .init(.init(spacing)), alignment: alignment, content: content()))
    }

    public static func horizontal<Content: WHATWG.HTML.View>(
        alignment: Layout.Cross.Alignment = .fill,
        spacing: W3C.CSS.Length = .rem(1),
        @WHATWG.HTML.Builder content: () -> Content
    ) -> Stack<Content> {
        Stack(.init(axis: .primary, spacing: .init(.init(spacing)), alignment: alignment, content: content()))
    }

    public static func grid<Content: WHATWG.HTML.View>(
        columns: Layout::Layout<W3C.CSS.Length, Self>.Grid<Content>.Lazy.Columns,
        spacing: W3C.CSS.Length = .zero,
        @WHATWG.HTML.Builder content: () -> Content
    ) -> Grid<Content> {
        Grid(.init(columns: columns, spacing: .init(.init(spacing)), content: content()))
    }
}
