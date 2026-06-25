//
//  WelcomePage.swift
//  pokemonDemo
//
//  Created by song on 2026/5/12.
//

import SwiftUI

struct WelcomePage: View {
    @AppStorage("isFirstLaunch") private var isFirstLaunch = true
    
    var body: some View {
        ZStack {
            Color.blue.ignoresSafeArea()
            Text("hello world")
                .font(.largeTitle)
                .foregroundStyle(.white)
        }
        .onAppear {
            Task {
                try await Task.sleep(nanoseconds: 2_000_000_000)
                isFirstLaunch = false
            }
        }
    }
}

#Preview {
    WelcomePage()
}
