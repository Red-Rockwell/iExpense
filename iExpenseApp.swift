//
//  iExpenseApp.swift
//  iExpense
//
//  Created by John Bradshaw on 12/05/2025.
//

import SwiftData
import SwiftUI

@main
struct iExpenseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: ExpenseItem.self)
    }
}









