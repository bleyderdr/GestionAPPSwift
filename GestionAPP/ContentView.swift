//
//  ContentView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 2/06/26.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    var body: some View {
        TabsView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: MovementModel.self, inMemory: true)
}

