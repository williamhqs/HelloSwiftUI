//
//  GrammarView.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/7.
//

import SwiftUI
import Combine
import Playgrounds

final class NewViewModel: ObservableObject {
    @Published var text: String = ""
    
    init() {
        Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .map{ "Tick: \($0)"}
            .assign(to: &$text)
    }
    
    deinit {
        print(#function)
    }
}

struct GrammarView: View {
    
    @StateObject var viewModel: NewViewModel = NewViewModel()
    @State var text: String = ""
    var body: some View {
        VStack {
            Text(viewModel.text)
                .padding()
        }
    }
}

#Preview {
    GrammarView(viewModel: NewViewModel())
}

#Preview {
    NavigationStack {
        ContentView()
    }
}
