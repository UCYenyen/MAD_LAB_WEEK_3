//
//   ExpenseListView.swift
//  0706012410005_Week3_Lab
//
//  Created by Bryan Fernando Dinata on 27/02/26.
//

import SwiftUI

struct ExpenseListView: View {
    @State private var searchText = ""
    
    var body: some View {
        VStack {
            HStack {
                HStack {
                    TextField("Value", text: $searchText)
                }
                .padding(12)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                
                Image(systemName: "line.3.horizontal.decrease.circle")
                    .font(.title2)
                    .foregroundColor(.gray)
            }
            .padding()
            
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(0..<6, id: \.self) { _ in
                        ExpenseCardView()
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    ExpenseListView()
}
