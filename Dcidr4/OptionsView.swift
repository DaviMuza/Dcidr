//
//  OptionsView.swift
//  Dcidr4
//
//  Created by Davi Muza on 30/07/26.
//

import SwiftUI

struct OptionsView: View {
    @State var questions: Questions
    @State private var hideOptions = false
//    @State private var answerSheet = false
    var body: some View {
        NavigationStack{
            
            VStack{
                VStack{
                    Text("2/4")
                        .foregroundStyle(.white)
                        .font(.largeTitle.bold())
                }
                .frame(width: 350, height: 70)
                .background( Color(red: 231/255, green: 28/255, blue: 60/255))
                Spacer()
                Text("Enter your options")
                    .font(.largeTitle.bold())
                Text("how many you want!")
                TextField("Type Here", text: $questions.option)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                Spacer()
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(questions.userOptions, id: \.self) { option in
                            HStack{
                                Text(option)
                                    .frame(width: 80, height: 40)
                                    .background(.ultraThinMaterial)
                                    .cornerRadius(20)
                                    .overlay(RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.secondary, lineWidth: 1)
                               )
                            }
                        }
                    }
                }
//                .frame(width:350, height: 30)
//                .clipShape(.rect(cornerRadius:20))
////                        .padding()
//                .background(.ultraThinMaterial)
                
                HStack {
                    Button("Add Option"){
                        questions.userOptions.append(questions.option)
                        print(questions.userOptions)
                        questions.option = ""
                    }
                    .padding()
                    .tint(Color(red: 231/255, green: 28/255, blue: 60/255))
                    .disabled(questions.hasValidQuestion == false)
                    .buttonStyle(.glassProminent)
                    .disabled(questions.option.isEmpty)
                    
                    
                    NavigationLink("Answer!"){
//                        answerSheet.toggle()
//                        AnswerView(questions: questions)
//                        print(questions.appDecision)
                        
                        MagnifiedView(questions: questions)
                    }
//                    .disabled(questions.hasValidQuestion == false)
                    .padding()
                    .tint(Color(red: 231/255, green: 28/255, blue: 60/255))
                    .disabled(questions.hasValidQuestion == false)
                    .buttonStyle(.glassProminent)
                }
                .padding()
            }
            .frame(width:350, height: 350)
            .background(.ultraThinMaterial)
            .cornerRadius(20)
            .navigationBarBackButtonHidden()
            .navigationTitle(Text("\(questions.question)"))
            .navigationBarTitleDisplayMode(.inline)
//            .sheet(isPresented: $answerSheet){
//                AnswerView(questions: questions)
//                    .presentationDetents([.medium])
//            }
        }
    }
}



#Preview {
    OptionsView(questions: Questions(question: "", option: "", userOptions: []) )
}
