//
//  ContentView.swift
//  MovieApp
//
//  Created by tran tung on 16/08/2025.
//

import SwiftUI
import KMMShared
struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            Button("Test Get Movies") {
                           testKmmClasses()
                       }
                       .padding()
                       .background(Color.blue)
                       .foregroundColor(.white)
                       .cornerRadius(8)
        }.padding()
    }
    
    func testKmmClasses(){
        
        let shareKoin = ShareKoin()
        let getMoviesUseCase = shareKoin.getGetMoviesUseCaseIos()
        getMoviesUseCase.invoke(searchQuery:"",onResult:{moviesList in
        print(moviesList)
        },onError:{  error in
            
        })
    }
}

#Preview {
    ContentView()
}
