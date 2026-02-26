//
//  Language.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//

import Foundation

struct Language: Identifiable, Hashable {
    let id = UUID()
    let code: String // Language code (e.g., "en" for English, "es" for Spanish)
    let name: String // Language name (e.g., "English", "Spanish")
}

let languages = [
    Language(code: "en", name: "English"),
    Language(code: "es", name: "Spanish"),
    Language(code: "fr", name: "French"),
    Language(code: "zh-CN", name: "Chinese"),
    Language(code: "ko", name: "Korean"),
    Language(code: "ja", name: "Japanese"),
    Language(code: "tl", name: "Filipino"),
]
