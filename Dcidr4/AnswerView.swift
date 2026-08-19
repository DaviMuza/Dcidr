//
//  AnswerView.swift
//  Dcidr4
//
//  Created by Davi Muza on 28/07/26.
//

import SwiftUI

struct AnswerView: View {
    @State var questions: Questions
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack {
            VStack{
                VStack{
                    Text("4/4")
                        .foregroundStyle(.white)
                        .font(.largeTitle.bold())
                }
                .frame(width: 350, height: 70)
                .background( Color(red: 231/255, green: 28/255, blue: 60/255))
                .background(Color.white)
                Spacer()
                Text("Dcidr decided")
                    .font(.title.bold())
                Text("\(questions.winningResult)!")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color(red: 231/255, green: 28/255, blue: 60/255))
                Spacer()
                HStack{
                    
                        NavigationLink("Roll Again!"){
                            MagnifiedView(questions: questions)
                        }
                        .navigationBarBackButtonHidden()
                        .tint(Color(red: 231/255, green: 28/255, blue: 60/255))
                        .buttonStyle(.borderedProminent)
                    
                    Text("or")
                    NavigationLink("New question"){
                        QuestionView(questions: questions)
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        questions.question.removeAll()
                        questions.userOptions.removeAll()
                    })
                    .tint(Color(red: 231/255, green: 28/255, blue: 60/255))
                    .buttonStyle(.borderedProminent)
                    
                    
                }
                Spacer()
            }
            .navigationBarBackButtonHidden()
            .frame(width: 350, height: 350)
            .background(.ultraThinMaterial)
            .clipShape(.rect(cornerRadius:20))
//            .toolbar{
//                ToolbarItem(placement: .navigationBarTrailing){
//                    Button("Dismiss", systemImage: "checkmark"){
//                        dismiss()
//                    }
//                    
//                }
//            }
        }
    
        
    }
}

#Preview {
    AnswerView(questions: Questions(question: "", option: "", userOptions: []))
        .colorScheme(.dark)
}
