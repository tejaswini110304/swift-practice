//
//  TaskManagerApp.swift
//  TaskManager
//
//  Created by Venkata Yaswanth on 16/12/26.
//

import SwiftUI
import SwiftData
@main
struct TaskManagerApp: App {
    var body: some Scene {
        WindowGroup {//it create the app main window
            ContentView()//it display the main screen
        }
        .modelContainer(for: TaskItem.self)
    }
}
