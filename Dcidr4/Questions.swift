//
//  Questions.swift
//  Dcidr4
//
//  Created by Davi Muza on 28/07/26.
//

import Foundation

@Observable

class Questions{
   
    var question:String
    var userOptions: [String] = []
    var option:String
    var winningResult = ""
    init(question: String, option:String, userOptions: [String]) {
        self.question = question
        self.option = option
        self.userOptions = userOptions
    }
   
    
//    var hasValid: Bool{
//        for field in [question, userOptions]{
//            if field.trimmingCharacters(in: .whitespaces).isEmpty {return false}
//        }
//        return true
//    }
    
//    var hasValidOptions: Bool{
//        if userOptions.isEmpty { return false }
//        return true
//    }
    
    
    var hasValidQuestion: Bool{
        if question.trimmingCharacters(in: .whitespaces).isEmpty {return false}
        return true
    }
    
    var appDecision: String{
        let decision = userOptions.randomElement()
        return decision ?? "no value inside the array"
    }
    
    var optionsCount: Bool{
        if userOptions.count < 2 {return false}
        return true
    }

    
}

