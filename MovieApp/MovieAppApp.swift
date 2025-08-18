//
//  MovieAppApp.swift
//  MovieApp
//
//  Created by tran tung on 16/08/2025.
//

import SwiftUI
import KMMShared
@main
struct MovieAppApp: App {
    init() {
           KoinInitializer().initialize()
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
