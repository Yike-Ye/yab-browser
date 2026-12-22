import Testing
@testable import Fast

struct ChatReplyTests {
    @Test func aReplyCopiesAsPlainWordsWithItsLinesKept() {
        let reply = """
        ## Result

        It is **done**, see [the page](https://example.com/a "title") and `run.sh`.

        - first
        - second

        ```swift
        let x = 1
        ```
        """
        #expect(ChatReply.text(reply) == """
        Result

        It is done, see the page (https://example.com/a) and run.sh.

        - first
        - second

        let x = 1
        """)
    }
}
