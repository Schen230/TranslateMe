//
//  Translation.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//

import Foundation
import FirebaseFirestore

struct Translation: Codable, Identifiable {
    @DocumentID var id: String? // Firestore document ID
    let sourceLanguage: String // Language code or name for the source
    let targetLanguage: String // Language code or name for the target
    let sourceText: String // Original text to be translated
    let translatedText: String // Translated text
    let timestamp: Date // Timestamp for when the translation was saved
    
    init(sourceLanguage: String, targetLanguage: String, sourceText: String, translatedText: String) {
        self.sourceLanguage = sourceLanguage
        self.targetLanguage = targetLanguage
        self.sourceText = sourceText
        self.translatedText = translatedText
        self.timestamp = Date() // Capture the current date and time
    }
}
