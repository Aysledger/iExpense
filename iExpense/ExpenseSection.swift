//
//  ExpenseSection.swift
//  iExpense
//
//  Created by Aytan Gurbanova on 21.02.2026.
//

import SwiftUI

struct ExpenseSection: View {
  let title: String
  let expenses: [ExpenseItem]
  let deleteItems: (IndexSet) -> Void
  let localCurrency = Locale.current.currency?.identifier ?? "EUR"
  
  var body: some View {
    Section(title) {
      ForEach(expenses) { item in
        HStack {
          VStack(alignment: .leading) {
            Text(item.name)
              .font(.headline)
            Text(item.type)
          }
          Spacer()
          Text(item.amount, format: .currency(code: localCurrency))
            .foregroundStyle(item.amount < 100 ? Color.red : Color.green)
          
          
        }
      }
      .onDelete(perform: deleteItems)
    }
  }
}

#Preview {
  ExpenseSection(title: "Personal", expenses: []) { _ in
    
  }
}
