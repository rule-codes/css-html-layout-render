import Axis
public import CSS_HTML_Rendering
import Geometry
import HTML_Rendering
public import Layout
import W3C_CSS

extension CSS.HTML.Layout {

    /// The rendering of a `Layout` as HTML with CSS, and the coordinate space such a layout lives in.
    ///
    /// A `Layout<W3C.CSS.Length, CSS.HTML.Layout.Render>` value is an HTML view: a stack renders as a flex
    /// container and a lazy grid as a CSS grid.
    public enum Render {}
}

extension CSS.HTML.Layout.Render {

    /// A stack of `content` laid out in a column, its children stretched across it by default.
    public static func vertical<Content: WHATWG.HTML.View>(
        alignment: Cross.Alignment = .fill,
        spacing: W3C.CSS.Length = .rem(1),
        @WHATWG.HTML.Builder content: () -> Content
    ) -> Layout::Layout<W3C.CSS.Length, Self>.Stack<Content> {
        .init(axis: .secondary, spacing: .init(.init(spacing)), alignment: alignment, content: content())
    }

    /// A stack of `content` laid out in a row, its children stretched across it by default.
    public static func horizontal<Content: WHATWG.HTML.View>(
        alignment: Cross.Alignment = .fill,
        spacing: W3C.CSS.Length = .rem(1),
        @WHATWG.HTML.Builder content: () -> Content
    ) -> Layout::Layout<W3C.CSS.Length, Self>.Stack<Content> {
        .init(axis: .primary, spacing: .init(.init(spacing)), alignment: alignment, content: content())
    }

    /// A lazy grid of `content` in `columns`, with `spacing` between its rows and between its columns.
    public static func grid<Content: WHATWG.HTML.View>(
        columns: Layout::Layout<W3C.CSS.Length, Self>.Grid<Content>.Lazy.Columns,
        spacing: W3C.CSS.Length = .zero,
        @WHATWG.HTML.Builder content: () -> Content
    ) -> Layout::Layout<W3C.CSS.Length, Self>.Grid<Content>.Lazy {
        .init(columns: columns, spacing: .init(.init(spacing)), content: content())
    }
}
