//
//  PlayerState.swift
//  CashflowRU
//
//  Состояние игрока
//

import Foundation

struct PlayerState: Codable {
    // Время
    var age: Int = 28              // Возраст в годах
    var month: Int = 6             // Текущий месяц (1-12)
    var year: Int = 2024           // Текущий год
    
    // Финансы
    var money: Double = 450_000    // Баланс
    var income: Double = 80_000     // Ежемесячный доход
    var expenses: Double = 50_000  // Базовые расходы
    var debt: Double = 2_500_000   // Долги (ипотека)
    var debtPayment: Double = 25_000 // Платёж по долгу в месяц
    
    // Метрики жизни
    var stress: Double = 40         // 0-100
    var health: Double = 70        // 0-100
    var relationships: Double = 60 // 0-100
    var networking: Double = 50    // 0-100
    var efficiency: Double = 1.0   // 0.5-1.1
    
    // Текущее состояние
    var currentRoutine: DailyRoutine?
    var history: [TurnRecord] = []
    
    // Ограничения метрик
    mutating func clampMetrics() {
        stress = max(0, min(100, stress))
        health = max(0, min(100, health))
        relationships = max(0, min(100, relationships))
        networking = max(0, min(100, networking))
        efficiency = max(0.5, min(1.1, efficiency))
    }
}

struct TurnRecord: Codable {
    let turnNumber: Int
    let routine: String
    let duration: String
    let age: Int
    let month: Int
    let year: Int
    let moneyChange: Double
    let stressChange: Double
    let events: [String]
}

