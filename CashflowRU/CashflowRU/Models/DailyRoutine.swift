//
//  DailyRoutine.swift
//  CashflowRU
//
//  Режим дня (распределение 24 часов)
//

import Foundation

struct DailyRoutine: Codable, Identifiable {
    let id: String
    let name: String
    let description: String
    
    // Распределение времени (часы в сутки)
    let sleepHours: Double
    let workHours: Double
    let familyHours: Double
    let restHours: Double
    let networkingHours: Double
    
    // Эффекты на метрики (за месяц)
    let incomeMultiplier: Double      // Множитель дохода
    let stressPerMonth: Double        // Изменение стресса
    let healthPerMonth: Double        // Изменение здоровья
    let relationshipsPerMonth: Double // Изменение отношений
    let networkingPerMonth: Double    // Изменение нетворкинга
    let baseEfficiency: Double       // Базовая эффективность (0.5-1.1)
    
    // Предупреждения
    let warnings: [String]?
    
    static let overwork = DailyRoutine(
        id: "overwork",
        name: "Переработки ради денег",
        description: "Сон 6ч, работа 11ч, семья 1ч, отдых 0ч",
        sleepHours: 6,
        workHours: 11,
        familyHours: 1,
        restHours: 0,
        networkingHours: 1,
        incomeMultiplier: 1.4,
        stressPerMonth: 15,
        healthPerMonth: -5,
        relationshipsPerMonth: -5,
        networkingPerMonth: -3,
        baseEfficiency: 0.9,
        warnings: ["Высокий риск выгорания при длительном использовании"]
    )
    
    static let balance = DailyRoutine(
        id: "balance",
        name: "Баланс работа-семья",
        description: "Сон 7-8ч, работа 8ч, семья 3-4ч, отдых 1-2ч",
        sleepHours: 7.5,
        workHours: 8,
        familyHours: 3.5,
        restHours: 1.5,
        networkingHours: 1.5,
        incomeMultiplier: 1.0,
        stressPerMonth: 2,
        healthPerMonth: 2,
        relationshipsPerMonth: 5,
        networkingPerMonth: 2,
        baseEfficiency: 1.0,
        warnings: nil
    )
    
    static let studyWork = DailyRoutine(
        id: "study_work",
        name: "Учёба + подработка",
        description: "Сон 7ч, учёба 6-8ч, работа 4-6ч",
        sleepHours: 7,
        workHours: 5,
        familyHours: 1.5,
        restHours: 0.5,
        networkingHours: 1.5,
        incomeMultiplier: 0.7,
        stressPerMonth: 10,
        healthPerMonth: -2,
        relationshipsPerMonth: -2,
        networkingPerMonth: 1,
        baseEfficiency: 0.85,
        warnings: ["Риск отчисления при низкой эффективности учёбы"]
    )
    
    static let rest = DailyRoutine(
        id: "rest",
        name: "Восстановление / Отдых",
        description: "Сон 8-9ч, работа 4-6ч, семья 4-5ч, отдых 3-4ч",
        sleepHours: 8.5,
        workHours: 5,
        familyHours: 4.5,
        restHours: 3.5,
        networkingHours: 1.5,
        incomeMultiplier: 0.6,
        stressPerMonth: -25,
        healthPerMonth: 10,
        relationshipsPerMonth: 10,
        networkingPerMonth: 1,
        baseEfficiency: 1.1,
        warnings: nil
    )
    
    static let allRoutines: [DailyRoutine] = [
        .overwork,
        .balance,
        .studyWork,
        .rest
    ]
}

