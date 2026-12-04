//
//  ObservationView.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/2.
//

import SwiftUI
import Observation

@Observable
final class ObservationViewModel {
    var username: String = "Jim"
    var age: Int = 18
}

struct ObservationView: View {
    
    @State var viewModel = CombineViewModel()
    
    var body: some View {
        let randomColor = Color(
            red:   .random(in: 0...1),
            green: .random(in: 0...1),
            blue:  .random(in: 0...1)
        )
        VStack(spacing: 8) {
            Text("name: \(viewModel.username)")
                .background(randomColor)
            Button("change age") {
                viewModel.age += 1
                print("age is", viewModel.age)
            }.padding()
        }
    }
}

#Preview {
    ObservationView()
}
