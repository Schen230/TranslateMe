//
//  TranslateMeApp.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//

import SwiftUI
import FirebaseCore

@main
struct TranslateMeApp: App {
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
