//
//  TransformedText.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 11/3/25.
//

import Foundation
import FoundationModels

@Generable
struct TransformedText {
    @Guide(description: "The original input text before transformation.")
    let originalText: String
    
    @Guide(description: "The transformed or processed version of the text.")
    let transformedText: String
    
    @Guide(description: "A brief description of what transformation was applied (e.g., 'summarized', 'translated to Spanish', 'simplified').")
    let transformationType: String
    
}
