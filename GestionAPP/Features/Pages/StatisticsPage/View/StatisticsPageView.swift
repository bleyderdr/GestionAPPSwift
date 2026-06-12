import SwiftUI
import Charts
import SwiftData

enum Periodo: String, CaseIterable {
    case monthly = "Mensual"
    case quarterly = "Trimestral"
    case yearly = "Anual"
}

struct StatisticsPageView: View {

    @Query(sort: \MovementModel.date, order: .reverse)
    private var movements: [MovementModel]

    @State var selectedPeriod: Periodo = .monthly

    var expenses: [MovementModel] {
        movements.filter { $0.type == .expense }
    }

    var filteredExpenses: [MovementModel] {
        let calendar = Calendar.current
        let now = Date()

        switch selectedPeriod {
        case .monthly:
            return expenses.filter {
                calendar.isDate($0.date, equalTo: now, toGranularity: .month)
            }
        case .quarterly:
            guard let start = calendar.date(byAdding: .month, value: -3, to: now) else {
                return []
            }
            return expenses.filter { $0.date >= start }
        case .yearly:
            return expenses.filter {
                calendar.isDate($0.date, equalTo: now, toGranularity: .year)
            }
        }
    }

    var categoryTotals: [CategoryTotal] {
        let grouped = Dictionary(grouping: filteredExpenses, by: \.category)

        return grouped.map { category, movements in
            let total = movements.reduce(0) { $0 + ($1.value ?? 0) }
            return CategoryTotal(category: category, total: total)
        }
        .sorted { $0.total > $1.total }
    }

    var totalSpent: Double {
        categoryTotals.reduce(0) { $0 + $1.total }
    }

    var body: some View {
        VStack {
            PickerSelectorView(selection: $selectedPeriod)
                
            
            HStack{
                GraficsView(categoryTotals: categoryTotals)
                    .frame(width: 220, height: 220)
                VStack{
                    ForEach(categoryTotals) { item in
                        HStack {
                            Circle()
                                .fill(EstiloIcon.colorFor(item.category))
                                .frame(width: 12, height: 12)
                            
                            VStack {
                                Text(item.category.rawValue.capitalized)
                                    .font(.mediumRegular)
                                Text("$\(item.total, specifier: "%.0f")")
                            }
                            Spacer()
                            Text("\(percentage(for: item))%")
                        }
                        .padding(.trailing)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private func percentage(for item: CategoryTotal) -> Int {
        guard totalSpent > 0 else { return 0 }
        return Int((item.total / totalSpent) * 100)
    }
}

struct GraficsView: View {

    let categoryTotals: [CategoryTotal]

    var body: some View {
        VStack {
            Chart(categoryTotals) { item in
                SectorMark(
                    angle: .value("Valor", item.total),
                    innerRadius: .ratio(0.55)
                )
                .foregroundStyle(EstiloIcon.colorFor(item.category))
            }
        }
        .padding()
    }
}

private struct PickerSelectorView: View {

    @Binding var selection: Periodo

    var body: some View {
        Picker("", selection: $selection) {
            ForEach(Periodo.allCases, id: \.self) { periodo in
                Text(periodo.rawValue)
                    .tag(periodo)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
    }
}

struct CategoryTotal: Identifiable {
    let id = UUID()
    let category: CategoryMovement
    let total: Double
}

#Preview {
    StatisticsPageView()
}
