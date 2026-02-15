//
//  swiftUILearningApp.swift
//  swiftUILearning
//
//  Created by Mac on 09/06/25.
//

import SwiftUI

@main
struct swiftUILearningApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
