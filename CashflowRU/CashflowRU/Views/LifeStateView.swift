//
//  LifeStateView.swift
//  CashflowRU
//
//  Экран состояния жизни
//

import SwiftUI

struct LifeStateView: View {
    @EnvironmentObject var game: GameEngine
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Финансы
                    financesSection
                    
                    // Метрики жизни
                    metricsSection
                    
                    // Активные процессы
                    activeProcessesSection
                    
                    // Кнопка действия
                    Button(action: {
                        // TODO: Переход к выбору режима дня
                    }) {
                        Text("Сделать ход")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                    .padding(.top, 20)
                }
                .padding()
            }
            .navigationTitle("Кэшфлоу по-русски")
        }
    }
    
    // Заголовок с возрастом
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "person.fill")
                    .foregroundColor(.blue)
                Text("Александр, \(game.player.age) лет")
                    .font(.title2)
                    .fontWeight(.semibold)
            }
            
            HStack {
                Image(systemName: "calendar")
                    .foregroundColor(.gray)
                Text("\(monthName(game.player.month)) \(game.player.year)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    // Финансы
    private var financesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "dollarsign.circle.fill")
                    .foregroundColor(.green)
                Text("Финансы")
                    .font(.headline)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                MetricRow(label: "Баланс", value: game.player.money, format: .currency)
                MetricRow(label: "Доход", value: game.player.income, format: .currency, suffix: "/мес")
                MetricRow(label: "Расходы", value: game.player.expenses, format: .currency, suffix: "/мес")
                MetricRow(label: "Ипотека", value: game.player.debt, format: .currency, suffix: " (\(formatCurrency(game.player.debtPayment))/мес)")
                
                let netFlow = game.player.income - game.player.expenses - game.player.debtPayment
                MetricRow(label: "Чистый поток", value: netFlow, format: .currency, suffix: "/мес", color: netFlow >= 0 ? .green : .red)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 5)
    }
    
    // Метрики жизни
    private var metricsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "chart.bar.fill")
                    .foregroundColor(.purple)
                Text("Жизненные метрики")
                    .font(.headline)
            }
            
            VStack(spacing: 12) {
                MetricBar(name: "Стресс", value: game.player.stress, max: 100, color: stressColor)
                MetricBar(name: "Здоровье", value: game.player.health, max: 100, color: healthColor)
                MetricBar(name: "Отношения", value: game.player.relationships, max: 100, color: relationshipsColor)
                MetricBar(name: "Нетворкинг", value: game.player.networking, max: 100, color: networkingColor)
                
                HStack {
                    Text("Эффективность:")
                        .font(.subheadline)
                    Spacer()
                    Text("\(Int(game.player.efficiency * 100))%")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(efficiencyColor)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 5)
    }
    
    // Активные процессы
    private var activeProcessesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "list.bullet")
                    .foregroundColor(.orange)
                Text("Активные процессы")
                    .font(.headline)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                ProcessRow(icon: "briefcase.fill", text: "Работа: Менеджер проекта (стабильно)")
                ProcessRow(icon: "person.2.fill", text: "Семья: Партнёр, ребёнок 4 года")
                ProcessRow(icon: "house.fill", text: "Ипотека: осталось ~15 лет")
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 5)
    }
    
    // Цвета для метрик
    private var stressColor: Color {
        if game.player.stress > 70 { return .red }
        if game.player.stress > 50 { return .orange }
        return .green
    }
    
    private var healthColor: Color {
        if game.player.health > 70 { return .green }
        if game.player.health > 50 { return .orange }
        return .red
    }
    
    private var relationshipsColor: Color {
        if game.player.relationships > 70 { return .green }
        if game.player.relationships > 50 { return .orange }
        return .red
    }
    
    private var networkingColor: Color {
        if game.player.networking > 60 { return .green }
        if game.player.networking > 40 { return .orange }
        return .red
    }
    
    private var efficiencyColor: Color {
        if game.player.efficiency > 0.9 { return .green }
        if game.player.efficiency > 0.7 { return .orange }
        return .red
    }
    
    // Вспомогательные функции
    private func monthName(_ month: Int) -> String {
        let months = ["", "Январь", "Февраль", "Март", "Апрель", "Май", "Июнь",
                      "Июль", "Август", "Сентябрь", "Октябрь", "Ноябрь", "Декабрь"]
        return months[safe: month] ?? "Неизвестно"
    }
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "RUB"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: value)) ?? "\(Int(value)) ₽"
    }
}

// Компоненты
struct MetricRow: View {
    let label: String
    let value: Double
    let format: NumberFormat
    var suffix: String = ""
    var color: Color = .primary
    
    enum NumberFormat {
        case currency
        case number
    }
    
    var body: some View {
        HStack {
            Text(label + ":")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
            Text(formatValue(value) + suffix)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(color)
        }
    }
    
    private func formatValue(_ value: Double) -> String {
        switch format {
        case .currency:
            let formatter = NumberFormatter()
            formatter.numberStyle = .currency
            formatter.currencyCode = "RUB"
            formatter.maximumFractionDigits = 0
            return formatter.string(from: NSNumber(value: value)) ?? "\(Int(value)) ₽"
        case .number:
            return String(format: "%.1f", value)
        }
    }
}

struct MetricBar: View {
    let name: String
    let value: Double
    let max: Double
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(name + ":")
                    .font(.subheadline)
                Spacer()
                Text("\(Int(value))/\(Int(max))")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(color)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(.systemGray5))
                        .frame(height: 8)
                        .cornerRadius(4)
                    
                    Rectangle()
                        .fill(color)
                        .frame(width: geometry.size.width * CGFloat(value / max), height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(height: 8)
        }
    }
}

struct ProcessRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            Text("• " + text)
                .font(.subheadline)
        }
    }
}

extension Collection {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

#Preview {
    LifeStateView()
        .environmentObject(GameEngine())
}

