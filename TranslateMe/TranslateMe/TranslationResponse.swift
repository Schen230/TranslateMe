//
//  TranslationResponse.swift
//  TranslateMe
//
//  Created by Sunny Chen on 11/9/24.
//
// TranslateMe/Models/TranslationResponse.swift

import Foundation

struct TranslationResponse: Codable {
    let responseData: ResponseData
    
    struct ResponseData: Codable {
        let translatedText: String
    }
}
