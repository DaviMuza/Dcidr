//
//  MagnifiedView.swift
//  Dcidr4
//
//  Created by Davi Muza on 06/08/26.
//

import SwiftUI

struct MagnifiedView: View {
    @Environment(\.dismiss) var dismiss
    @State private var isSubscribed = false
    @State var questions: Questions
    @State var proxy: ScrollViewProxy?
    @State private var showingSheet = false
    @State private var showingAnswerView = false
    //    @State private var path: [App] = []
    //    @State private var pendingDestination: App?
    var wheelOptions: [String]{
        Array(repeating: questions.userOptions, count: 100).flatMap {$0}
    }
    
    var body: some View{
        //        Image(systemName: "checkmark.circle.fill")
        //            .font(.largeTitle)
        //            .foregroundStyle(isSubscribed ? .green : .red)
        //            .onTapGesture {
        //                withAnimation(.easeInOut(duration: 0.2)){
        //                    isSubscribed.toggle()
        //                }
        //            }
        
        
        ZStack {
            //            Color.blue
            //                .ignoresSafeArea()
            //            Color(red: 231/255, green: 28/255, blue: 60/255)
            //                .ignoresSafeArea()
            
            if showingAnswerView{
                AnswerView(questions: questions)
                    .transition(.opacity.combined(with: .scale))

                   
            }else{
                VStack {
                    VStack{
                        Text("3/4")
                            .foregroundStyle(.white)
                            .font(.largeTitle.bold())
                    }
                    .frame(width: 350, height: 70)
                    .background( Color(red: 231/255, green: 28/255, blue: 60/255))
                    Spacer()
                    ZStack {
                        //                    Color(red: 231/255, green: 28/255, blue: 60/255)
                        VStack {
                            ScrollViewReader{ p in
                                ScrollView{
                                    LazyVStack {
                                        ForEach(Array(wheelOptions.enumerated()), id: \.offset){index, option in
                                            Text(option)
                                                .frame(height: 100)
                                                .font(.largeTitle.bold())
                                                .id(index)
                                            
                                        }
                                        
                                    }
                                    //                                .sheet(isPresented: $showingSheet){
                                    //                                    AnswerView(questions: questions)
                                    //                                }
                                    
                                    .sheet(isPresented: $showingSheet){
                                        AnswerView(questions: questions)
                                        
                                    }
                                }
                                .frame(height: 100)
                                .onAppear{
                                    proxy = p
                                }
                            }
                            
                        }
                        .navigationBarBackButtonHidden()
                        RoundedRectangle(cornerRadius: 20)
                            .fill(.clear)
                            .frame(width: 250, height: 50)
                            .glassEffect(.clear, in: RoundedRectangle(cornerRadius: 20))
                            .opacity(0.5)
                            .allowsHitTesting(false)
                            .padding()
                    }
                    .frame(height: 100)
                    .padding()
                    Spacer()
                    Button("Roll"){
                        roll()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
                            withAnimation{
                                showingAnswerView.toggle()
                            }
                            
                            
                        }
                    }
                    .tint(Color(red: 231/255, green: 28/255, blue: 60/255))
                    .padding()
                    .buttonStyle(.glassProminent)
                    
                }
                .frame(width:350, height: 350)
                .background(.ultraThinMaterial)
                .cornerRadius(20)
            }
            
        }
    }
    
    func roll(){
        let winningIndex = Int.random(in: 0..<questions.userOptions.count)
        let wheelResult = winningIndex + (questions.userOptions.count * 5)
        questions.winningResult = questions.userOptions[winningIndex]
        withAnimation(.snappy(duration: 3)){
            proxy?.scrollTo(wheelResult, anchor: .center)
            print(wheelResult)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            withAnimation(.smooth){
                proxy?.scrollTo(0, anchor: .center)
            }
            
        }
    }
}
#Preview {
    MagnifiedView(questions: Questions(question: "", option: "", userOptions: ["sopa","macaco","super","soco"]))
}
