//
//  GestionAPPApp.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 2/06/26.
//

import SwiftUI
import SwiftData

@main
struct GestionAPPApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: MovementModel.self)
    }
}
