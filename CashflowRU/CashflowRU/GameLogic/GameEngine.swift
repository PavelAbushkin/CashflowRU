//
//  GameEngine.swift
//  CashflowRU
//
//  Основная игровая логика
//

import Foundation
import SwiftUI

class GameEngine: ObservableObject {
    @Published var player: PlayerState
    @Published var gameOver: Bool = false
    @Published var gameOverReason: String?
    
    init(player: PlayerState = PlayerState()) {
        self.player = player
    }
    
    // Обработка хода
    func processTurn(routine: DailyRoutine, duration: TurnDuration) {
        let months = duration.months
        
        // Сохраняем текущее состояние для истории
        let startMoney = player.money
        let startStress = player.stress
        
        // Применяем эффекты режима дня
        applyRoutineEffects(routine: routine, months: months)
        
        // Рассчитываем эффективность
        calculateEfficiency(routine: routine)
        
        // Обновляем возраст
        updateAge(months: months)
        
        // Сохраняем в историю
        let record = TurnRecord(
            turnNumber: player.history.count + 1,
            routine: routine.name,
            duration: duration.displayName,
            age: player.age,
            month: player.month,
            year: player.year,
            moneyChange: player.money - startMoney,
            stressChange: player.stress - startStress,
            events: []
        )
        player.history.append(record)
        
        // Проверяем условия поражения
        checkGameOver()
    }
    
    // Применение эффектов режима дня
    private func applyRoutineEffects(routine: DailyRoutine, months: Int) {
        let monthsDouble = Double(months)
        
        // Доход с учётом эффективности
        let actualIncome = player.income * routine.incomeMultiplier * player.efficiency * monthsDouble
        player.money += actualIncome
        
        // Расходы
        player.money -= player.expenses * monthsDouble
        player.money -= player.debtPayment * monthsDouble
        
        // Метрики
        player.stress += routine.stressPerMonth * monthsDouble
        player.health += routine.healthPerMonth * monthsDouble
        player.relationships += routine.relationshipsPerMonth * monthsDouble
        player.networking += routine.networkingPerMonth * monthsDouble
        
        // Ограничения
        player.clampMetrics()
        
        // Сохраняем текущий режим
        player.currentRoutine = routine
    }
    
    // Расчёт эффективности
    private func calculateEfficiency(routine: DailyRoutine) {
        var efficiency = routine.baseEfficiency
        
        // Модификаторы
        if player.stress > 70 {
            efficiency -= 0.15
        } else if player.stress > 50 {
            efficiency -= 0.05
        }
        
        if player.networking > 60 {
            efficiency += 0.1
        } else if player.networking < 30 {
            efficiency -= 0.1
        }
        
        // Хронический недосып
        if routine.sleepHours < 6 {
            efficiency -= 0.1
        }
        
        player.efficiency = max(0.5, min(1.1, efficiency))
    }
    
    // Обновление возраста
    private func updateAge(months: Int) {
        player.month += months
        
        while player.month > 12 {
            player.month -= 12
            player.age += 1
            player.year += 1
        }
    }
    
    // Проверка условий поражения
    private func checkGameOver() {
        if player.stress > 90 {
            gameOver = true
            gameOverReason = "Критический уровень стресса"
        } else if player.money < -1_000_000 {
            gameOver = true
            gameOverReason = "Банкротство"
        } else if player.efficiency < 0.5 {
            gameOver = true
            gameOverReason = "Критически низкая эффективность"
        }
    }
    
    // Сброс игры
    func resetGame() {
        player = PlayerState()
        gameOver = false
        gameOverReason = nil
    }
}

