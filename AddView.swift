//
//  AddView.swift
//  iExpense
//
//  Created by John Bradshaw on 15/05/2025.
//

import SwiftData
import SwiftUI


struct AddView: View {
    @Binding var path: NavigationPath
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var type = "Personal"
    @State private var amount = 0.0
    
    let types = ["Business", "Personal"]
        
    var body: some View {
        Form {
            if !name.isEmpty {
                Text("Name: \(name)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            
            Section {
                TextField("Expense name", text: $name)
                    .font(.title2)
            }
            
            Section {
                Picker("Type", selection: $type) {
                    ForEach(types, id: \.self) {
                        Text($0)
                    }
                }
                
                TextField("Amount", value: $amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .keyboardType(.decimalPad)
            }
        }
        .navigationTitle("Add Expense")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    if !path.isEmpty {
                        path.removeLast()
                    } else {
                        dismiss()
                    }
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    let item = ExpenseItem(name: name, type: type, amount: amount)
                    modelContext.insert(item)
                    if !path.isEmpty {
                        path.removeLast()
                    } else {
                        dismiss()
                    }
                }
                disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }
}

#Preview {
    AddView(path: .constant(NavigationPath()))
        .modelContainer(for: ExpenseItem.self, inMemory: true)
}
