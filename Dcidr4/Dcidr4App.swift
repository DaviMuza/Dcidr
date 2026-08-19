//
//  Dcidr4App.swift
//  Dcidr4
//
//  Created by Davi Muza on 28/07/26.
//

import SwiftUI

@main
struct Dcidr4App: App {
    var body: some Scene {
        WindowGroup {
            QuestionView(questions: Questions(question: "", option: "", userOptions: []))
        }
    }
}
