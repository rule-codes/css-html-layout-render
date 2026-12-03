import CSS_HTML_Layout_Rendering
import HTML_Rendering
import Testing

enum `CSS.HTML.Layout.Rendering Tests` {}

extension `CSS.HTML.Layout.Rendering Tests` {
    @Suite
    struct `CSS HTML Layout Rendering Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `CSS.HTML.Layout.Rendering Tests`.`CSS HTML Layout Rendering Tests`.Integration {
    @Test
    func `Spacer, HStack, and VStack construct and render`() {
        let spacer = WHATWG.HTML.Layout.Spacer()
        let hstack = WHATWG.HTML.Layout.HStack { spacer }
        let vstack = WHATWG.HTML.Layout.VStack { hstack }
        _ = vstack.body
    }
}
