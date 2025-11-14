//
//  CashflowRUApp.swift
//  CashflowRU
//
//  Created on 2025-01-XX
//

import SwiftUI

@main
struct CashflowRUApp: App {
    @StateObject private var gameEngine = GameEngine()
    
    var body: some Scene {
        WindowGroup {
            LifeStateView()
                .environmentObject(gameEngine)
        }
        .windowStyle(.automatic)
        .defaultSize(width: 1024, height: 768)
    }
}

