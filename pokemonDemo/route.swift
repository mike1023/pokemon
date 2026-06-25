//
//  route.swift
//  pokemonDemo
//
//  Created by song on 2026/5/12.
//

import Foundation
import SwiftUI
import Combine

// 全局路由管理
class AppRouter: ObservableObject {
    @Published var path = NavigationPath()
}


struct Route {
    static let searchResult = "searchResult"
    static let pokémonDetail = "pokémonDetail"
}
