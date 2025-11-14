//
//  TurnDuration.swift
//  CashflowRU
//
//  Длительность хода
//

import Foundation

enum TurnDuration: String, Codable, CaseIterable, Identifiable {
    case week = "week"
    case month = "month"
    case quarter = "quarter"
    case year = "year"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .week: return "Неделя"
        case .month: return "Месяц"
        case .quarter: return "3 месяца"
        case .year: return "Год"
        }
    }
    
    var months: Int {
        switch self {
        case .week: return 0  // Обрабатывается отдельно
        case .month: return 1
        case .quarter: return 3
        case .year: return 12
        }
    }
    
    var description: String {
        switch self {
        case .week:
            return "Максимальный контроль, все события будут замечены"
        case .month:
            return "Баланс контроля и прогресса, большинство событий будет замечено"
        case .quarter:
            return "Ощутимый прогресс, выше риск пропустить события"
        case .year:
            return "Рывок вперёд, но жизнь идёт фоном - многие события будут пропущены"
        }
    }
    
    var advantages: [String] {
        switch self {
        case .week:
            return ["✅ Максимальный контроль", "✅ Все события будут замечены", "✅ Можно быстро скорректировать стратегию"]
        case .month:
            return ["✅ Баланс контроля и прогресса", "✅ Большинство событий будет замечено"]
        case .quarter:
            return ["✅ Заметный прогресс в работе/бизнесе/учёбе"]
        case .year:
            return ["✅ Максимальный прогресс в долгосрочных проектах", "✅ Можно завершить обучение, запустить бизнес"]
        }
    }
    
    var disadvantages: [String] {
        switch self {
        case .week:
            return ["⚠️ Медленный прогресс"]
        case .month:
            return ["⚠️ Некоторые события могут пройти мимо"]
        case .quarter:
            return ["⚠️ Многие события пройдут без вашего участия", "⚠️ Последствия будут более тяжёлыми"]
        case .year:
            return ["⚠️ Большинство событий будет пропущено", "⚠️ Последствия могут быть критическими", "⚠️ Высокий риск выгорания, конфликтов, проблем со здоровьем"]
        }
    }
}

