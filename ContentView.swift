//
//  ContentView.swift
//  iExpense
//
//  Created by John Bradshaw on 12/05/2025.
//

import SwiftData
import SwiftUI

@Model
class ExpenseItem {
    var name: String
    var type: String
    var amount: Double
    
    init(name: String, type: String, amount: Double) {
        self.name = name
        self.type = type
        self.amount = amount
    }
}

enum SortType: String, CaseIterable, Identifiable {
    case name = "Name"
    case amount = "Amount"
    var id: String { rawValue }
}

struct ContentView: View {
    
    @Environment(\.modelContext) var modelContext
    @Query var expenses: [ExpenseItem]
    
    @State private var sortOrder = SortType.name
    @State private var filterType: String? = nil
    @State private var path = NavigationPath()
    
    
    var filteredExpenses: [ExpenseItem] {
        let filtered = filterType == nil ? expenses : expenses.filter { $0.type == filterType }
        
        switch sortOrder {
        case .name:
            return filtered.sorted { $0.name < $1.name }
        case .amount:
            return filtered.sorted { $0.amount < $1.amount }
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredExpenses) { item in
                    ExpenseRow(item: item)
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("iExpense")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Menu("Sort") {
                        Picker("Sort Order", selection: $sortOrder) {
                            ForEach(SortType.allCases) { sort in
                                Text(sort.rawValue).tag(sort)
                            }
                        }
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Menu("Filter") {
                        Button("All", action: { filterType = nil })
                        Button("Personal", action: { filterType = "Personal" })
                        Button("Business", action: { filterType = "Business" })
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink("Add", value: "add")
                }
            }
            .navigationDestination(for: String.self) { value in
                if value == "add" {
                    AddView(path: $path)
                        .navigationBarBackButtonHidden(true)
                }
            }
        }
    }

    
    func deleteItems(at offsets: IndexSet) {
        for offset in offsets {
            let index = filteredExpenses[offset]
            modelContext.delete(index)
        }
    }
}


struct ExpenseRow: View {
    let item: ExpenseItem
    
    var amountColor: Color {
        switch item.amount {
        case ..<10:
            return .green
        case ..<100:
            return .orange
        default:
            return .red
        }
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.headline)
                Text(item.type)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                .foregroundColor(amountColor)
        }
    }
}

#Preview {
    ContentView()
}
