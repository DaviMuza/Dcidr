//
//  QuestionView.swift
//  Dcidr4
//
//  Created by Davi Muza on 30/07/26.
//

import SwiftUI

struct QuestionView: View {
    @State var questions: Questions
    var body: some View {
        NavigationStack(){
            ZStack {
//                Color(red: 28/255, green: 28/255, blue: 28/255)
//                Color.primary
//                    .ignoresSafeArea()
                VStack{
                    VStack{
                        Text("1/4")
                            .foregroundStyle(.white)
                            .font(.largeTitle.bold())
                    }
                    .frame(width: 350, height: 70)
                    .background( Color(red: 231/255, green: 28/255, blue: 60/255))
                    Spacer()
                    Text("Enter your Question")
                        .foregroundStyle(.white)
                        .font(.largeTitle.bold())
                    TextField("Type Here", text: $questions.question)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                    
                    Spacer()
                    NavigationLink("Continue"){
                        OptionsView(questions: questions)
                    }
                    .padding()
                    .tint(Color(red: 231/255, green: 28/255, blue: 60/255))
                    .disabled(questions.hasValidQuestion == false)
                    .buttonStyle(.glassProminent)
                    
                    
                }
                .frame(width: 350, height: 350)
                .background(Color(red: 28/255, green: 28/255, blue: 28/255))
                .cornerRadius(20)
                .navigationTitle("Dcidr")
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarBackButtonHidden()
            }
        }
    }
}

#Preview {
    QuestionView(questions: Questions(question: "", option: "", userOptions: []))
}
