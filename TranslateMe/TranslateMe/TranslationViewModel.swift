//
//  TranslationViewModel.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//

import Foundation
import Combine

class TranslationViewModel: ObservableObject {
    @Published var inputText: String = ""
    @Published var translatedText: String = ""
    @Published var originalText: String = ""
    @Published var sourceLanguage: Language = languages.first!
    @Published var targetLanguage: Language = languages[3]
    
    private let firestoreManager = FirestoreManager() // Instance of FirestoreManager to save translations

    func translateText() {
        originalText = inputText // Store the original text
        
        // Use the selected source and target language codes in the API URL
        let urlString = "https://api.mymemory.translated.net/get?q=\(inputText)&langpair=\(sourceLanguage.code)|\(targetLanguage.code)&key=f89f5b2d518fa362a146"
        
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let data = data, error == nil else { return }
            do {
                let translationResponse = try JSONDecoder().decode(TranslationResponse.self, from: data)
                DispatchQueue.main.async {
                    self?.translatedText = translationResponse.responseData.translatedText
                }
            } catch {
                print("Error decoding JSON: \(error)")
            }
        }.resume()
    }
}


