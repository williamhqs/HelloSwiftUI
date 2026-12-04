//
//  L1View.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/2.
//

import SwiftUI

public struct L1View: View {
    @State private var currentSelection: String = "Combine"
    public init() {}
    public var body: some View {
        VStack {
            Picker("Choose", selection: $currentSelection) {
                ForEach(["Combine", "Observation"], id: \.self) { item in
                    Text(item)
                }
            }
            .pickerStyle(.segmented)
            .padding()
            
            switch currentSelection {
            case "Combine": CombineView()
            case "Observation": ObservationView()
            default:
                EmptyView()
            }
            Spacer()
        }
    }
}
