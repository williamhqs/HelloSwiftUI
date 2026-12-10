import SwiftUI
import CombineVSObservation
import Playgrounds
//import Debounce

enum DemoRoute: String, CaseIterable, Identifiable {
    case combineObservation
//    case mvi
    case grammar
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .combineObservation: return "Combine VS Observation"
//        case .mvi:                 return "MVI"
        case .grammar: return "&$ grammar"
        }
    }
}

struct ContentView: View {
    
    var body: some View {
        NavigationStack {
//            DebounceImage.sloth
//                .resizable()
//                .frame(width: 100, height: 100)
            List {
                ForEach(DemoRoute.allCases) { route in
                    NavigationLink(value: route) {
                        Text(route.title)
                    }
                }
            }
            .navigationDestination(for: DemoRoute.self) { route in
                switch route {
                case .combineObservation:
                    L1View().navigationTitle(route.title)
//                case .mvi:
//                    ArticleListView().navigationTitle(route.title)
                case .grammar:
                    GrammarView().navigationTitle(route.title)
                }
            }
            .navigationTitle("Hello SwiftUI")
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
