//
//  AddView.swift
//  iExpense
//
//  Created by Aytan Gurbanova on 01.02.2026.
//

import SwiftUI

struct AddView: View {
  @Environment(\.dismiss) var dismiss
  @State private var name = "Add new expense"
  @State private var type = "Personal"
  @State private var amount = 0.0
  
  var expenses: Expenses
  
  let types = ["Business", "Personal"]
  
  var body: some View {
      Form {
        
        Picker("Type", selection: $type) {
          ForEach(types, id: \.self) {
            Text($0)
          }
        }
        
        TextField("Amount", value: $amount, format: .currency(code: "EUR"))
        
      }
      .navigationTitle($name)
      .toolbar {
        ToolbarItem(placement: .confirmationAction) {
          Button("Save") {
            let item = ExpenseItem(name: name, type: type, amount: amount)
            expenses.items.append(item)
            dismiss()
          }
        }
        
        ToolbarItem(placement: .cancellationAction) {
          Button("Cancel", role: .cancel) {
            dismiss()
          }
        }
      }
      .navigationBarBackButtonHidden()
      .navigationBarTitleDisplayMode(.inline)
  }
}

#Preview {
  AddView(expenses: Expenses())
}
