import Foundation

/// Deliberately source-based: counts are independent of rendered Markdown styling.
struct WritingStatistics: Equatable, Sendable {
    let words: Int
    let hanCharacters: Int
    let characters: Int

    init(source: String) {
        var words = 0
        var han = 0
        var inWord = false
        for scalar in source.unicodeScalars {
            if Self.isHan(scalar.value) {
                han += 1
                inWord = false
            } else if CharacterSet.alphanumerics.contains(scalar) {
                if !inWord { words += 1 }
                inWord = true
            } else if inWord && (CharacterSet.nonBaseCharacters.contains(scalar)
                                 || scalar == "'" || scalar == "’" || scalar == "-" || scalar == ".") {
                // Preserve combining marks, apostrophes, hyphens, and decimals within tokens.
                continue
            } else {
                inWord = false
            }
        }
        self.words = words
        hanCharacters = han
        characters = source.count
    }

    private static func isHan(_ value: UInt32) -> Bool {
        switch value {
        case 0x3400...0x4DBF, 0x4E00...0x9FFF, 0xF900...0xFAFF,
             0x20000...0x2A6DF, 0x2A700...0x2B73F, 0x2B740...0x2B81F,
             0x2B820...0x2CEAF, 0x2CEB0...0x2EBEF, 0x2EBF0...0x2EE5F,
             0x2F800...0x2FA1F, 0x30000...0x323AF:
            true
        default:
            false
        }
    }
}

/// A temporary overlay; the underlying sidebar preferences are never rewritten.
struct WritingFocusState: Equatable, Sendable {
    var isActive = false

    func isVisible(configured: Bool) -> Bool {
        configured && !isActive
    }
}
