//
//  CombineView.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/2.
//

import SwiftUI
import Combine
//import Debounce

final class CombineViewModel: ObservableObject {
    @Published var username: String = "Jim"
    @Published var age: Int = 18
}

struct CombineView: View {
    
    @StateObject var viewModel = CombineViewModel()
    
    var body: some View {
        let randomColor = Color(
            red:   .random(in: 0...1),
            green: .random(in: 0...1),
            blue:  .random(in: 0...1)
        )
        VStack(spacing: 8) {
            Text("name: \(viewModel.username)")
                .background(randomColor)
                .padding()
            Button("change age") {
                viewModel.age += 1
                print("age is", viewModel.age)
            }.padding()
        }.onAppear() {
            hello()
        }
    }
}

#Preview {
    CombineView()
}
