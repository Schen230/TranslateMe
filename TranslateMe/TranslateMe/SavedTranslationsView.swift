//
//  SavedTranslationsView.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//

import SwiftUI
import FirebaseFirestore

// FirestoreManager to handle database interactions
class FirestoreManager: ObservableObject {
    private let db = Firestore.firestore()
    
    // Function to save translation
    func saveTranslation(_ translation: Translation, completion: @escaping (Error?) -> Void) {
        do {
            let _ = try db.collection("translations").addDocument(from: translation) { error in
                completion(error)
            }
        } catch let error {
            completion(error)
        }
    }
    
    // Function to fetch all translations
    func fetchTranslations(completion: @escaping ([Translation]?, Error?) -> Void) {
        db.collection("translations")
            .order(by: "timestamp", descending: true)
            .getDocuments { snapshot, error in
                if let error = error {
                    completion(nil, error)
                } else {
                    let translations = snapshot?.documents.compactMap { document -> Translation? in
                        try? document.data(as: Translation.self)
                    }
                    completion(translations, nil)
                }
            }
    }
    
    // Function to delete all translations
    func deleteAllTranslations(completion: @escaping (Error?) -> Void) {
        db.collection("translations").getDocuments { snapshot, error in
            if let error = error {
                completion(error)
                return
            }
            guard let documents = snapshot?.documents else {
                completion(nil)
                return
            }
            let batch = self.db.batch()
            documents.forEach { batch.deleteDocument($0.reference) }
            batch.commit { batchError in
                completion(batchError)
            }
        }
    }
}

// SavedTranslationsView to display saved translations
struct SavedTranslationsView: View {
    @StateObject private var firestoreManager = FirestoreManager()
    @State private var savedTranslations: [Translation] = []
    @State private var isLoading = true
    
    var body: some View {
        VStack {
            Text("Saved Translations")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            if isLoading {
                ProgressView("Loading translations...")
            } else {
                // Rounded list background
                List(savedTranslations) { translation in
                    VStack(alignment: .leading) {
                        Text("(\(translation.sourceLanguage)): \(translation.sourceText)")
                            .font(.headline)
                            .foregroundColor(.black)
                        Text("(\(translation.targetLanguage)): \(translation.translatedText)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.white)
                            .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 2)
                    )
                    .padding(.vertical, 4)
                }
                .listStyle(PlainListStyle())
            }
            
            // Delete button
            Button(action: deleteAllTranslations) {
                Text("Delete All Translations")
                    .foregroundColor(.red)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(8)
                    .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 2)
            }
            .padding(.bottom, 20)
            
            Spacer()
        }
        .navigationTitle("Saved Translations")
        .padding()
        .onAppear(perform: fetchTranslations)
    }
    
    private func fetchTranslations() {
        firestoreManager.fetchTranslations { translations, error in
            if let error = error {
                print("Error fetching translations: \(error)")
                isLoading = false
            } else if let translations = translations {
                savedTranslations = translations
                isLoading = false
            }
        }
    }
    
    private func deleteAllTranslations() {
        firestoreManager.deleteAllTranslations { error in
            if let error = error {
                print("Error deleting translations: \(error)")
            } else {
                savedTranslations.removeAll()
                print("All translations deleted successfully.")
            }
        }
    }
    
}

#Preview {
    SavedTranslationsView()
}
