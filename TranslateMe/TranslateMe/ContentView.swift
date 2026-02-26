//
//  ContentView.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TranslationViewModel()
    @StateObject private var firestoreManager = FirestoreManager()
    @State private var isShowingSavedTranslations = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                Text("Translate Me")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 40)
                
                // Inline Pickers for Source and Target Language
                HStack {
                    Picker("Source Language", selection: $viewModel.sourceLanguage) {
                        ForEach(languages) { language in
                            Text(language.name).tag(language)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    
                    // Swap button
                    Button(action: swapLanguages) {
                        Image(systemName: "arrow.left.arrow.right")
                            .foregroundColor(.blue)
                    }
                    
                    Picker("Target Language", selection: $viewModel.targetLanguage) {
                        ForEach(languages.filter { $0 != viewModel.sourceLanguage }) { language in
                            Text(language.name).tag(language)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                }
                .padding(.horizontal)
                .padding(.top, 20)
                
                // Display input text with custom styling
                VStack(alignment: .leading) {
                    Text(viewModel.sourceLanguage.name)
                        .font(.headline)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                            .frame(height: 100)
                        
                        TextField("Enter text", text: $viewModel.inputText)
                            .padding()
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.horizontal)
                
                // Translate button
                Button(action: {
                    viewModel.translateText() // Call the API to translate text
                }) {
                    Text("Translate Me")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding()
                
                // Display translated text area
                VStack(alignment: .leading) {
                    Text(viewModel.targetLanguage.name)
                        .font(.headline)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                            .frame(height: 100)
                        
                        Text(viewModel.translatedText)
                            .padding()
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Button to navigate to SavedTranslationsView
                Button(action: {
                    isShowingSavedTranslations = true
                }) {
                    Text("View Saved Translations")
                        .foregroundColor(.blue)
                }
                .padding(.bottom, 40)
                .navigationDestination(isPresented: $isShowingSavedTranslations) {
                    SavedTranslationsView()
                }
            }
            .onReceive(viewModel.$translatedText) { newTranslation in
                if !newTranslation.isEmpty {
                    saveTranslationToFirestore(sourceText: viewModel.inputText, translatedText: newTranslation)
                }
            }
        }
    }
    
    private func swapLanguages() {
        let tempLanguage = viewModel.sourceLanguage
        viewModel.sourceLanguage = viewModel.targetLanguage
        viewModel.targetLanguage = tempLanguage
        
        viewModel.inputText = viewModel.translatedText
        viewModel.translatedText = ""
    }
    
    // Function to save translation to Firestore
    private func saveTranslationToFirestore(sourceText: String, translatedText: String) {
        let translation = Translation(
            sourceLanguage: viewModel.sourceLanguage.name,
            targetLanguage: viewModel.targetLanguage.name,
            sourceText: sourceText,
            translatedText: translatedText
        )
        
        firestoreManager.saveTranslation(translation) { error in
            if let error = error {
                print("Failed to save translation: \(error)")
            } else {
                print("Translation saved successfully!")
            }
        }
    }
}

#Preview {
    ContentView()
}
