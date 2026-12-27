import Foundation

@main
struct WritingToolsSmoke {
    static func main() {
        let empty = WritingStatistics(source: "")
        precondition(empty.words == 0 && empty.hanCharacters == 0 && empty.characters == 0)

        let multilingual = "Hello world Привет мир 中文"
        let stats = WritingStatistics(source: multilingual)
        precondition(stats.words == 4 && stats.hanCharacters == 2 && stats.characters == multilingual.count)

        let technical = WritingStatistics(source: "# A1 foo-bar can't 2.5\n𠀀")
        precondition(technical.words == 4 && technical.hanCharacters == 1)
        let emoji = WritingStatistics(source: "👩‍💻")
        precondition(emoji.words == 0 && emoji.characters == 1)

        var focus = WritingFocusState()
        precondition(focus.isVisible(configured: true) && !focus.isVisible(configured: false))
        focus.isActive = true
        precondition(!focus.isVisible(configured: true) && !focus.isVisible(configured: false))
        focus.isActive = false
        precondition(focus.isVisible(configured: true) && !focus.isVisible(configured: false))
        print("PASS: multilingual counts, grapheme count, and reversible focus state")
    }
}
