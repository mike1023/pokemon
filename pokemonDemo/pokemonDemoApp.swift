//
//  pokemonDemoApp.swift
//  pokemonDemo
//
//  Created by song on 2026/5/12.
//

import SwiftUI

@main
struct pokemonDemoApp: App {
    @AppStorage("isFirstLaunch") private var isFirstLaunch = true
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                if isFirstLaunch {
                    WelcomePage()
                } else {
                    HomeView()
                }
            }
            .animation(.easeInOut(duration: 0.7), value: isFirstLaunch)
            .transition(.opacity)
        }
    }
}
