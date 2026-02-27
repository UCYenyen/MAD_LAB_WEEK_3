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
            HStack(spacing: 12) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Value", text: $searchText)
                }
                .padding(12)
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 30))
                
                Button(action: {}) {
                    Image(systemName: "line.3.horizontal.decrease")
                        .font(.title3)
                        .padding(12)
                        .foregroundColor(.gray)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                }
            }
            .padding()
            
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(0..<20, id: \.self) { _ in
                        ExpenseCardView()
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
    }
}

#Preview {
    ExpenseListView()
}
