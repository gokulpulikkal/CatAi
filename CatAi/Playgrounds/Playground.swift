//
//  Playground.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/16/25.
//

import Foundation
import FoundationModels
import Playgrounds

#Playground {
    let instructions = """
        Your job is to proofread or rewrite text for the user.
        Fix grammar, spelling, and punctuation errors.
        Improve clarity and tone while keeping the original meaning.
        """

    let session = LanguageModelSession(instructions: instructions)
    let inputText = "I'm Gokul and I'm 29 years old. I wanna be a solo freelance developer"
    let prompt = """
        Text to make it professional after fixing issues with it:
        \(inputText)
        """
    let response = try await session.respond(to: prompt,
                                             generating: TransformedText.self)
}
