//
//  ExpenseCardView.swift
//  0706012410005_Week3_Lab
//
//  Created by Bryan Fernando Dinata on 27/02/26.
//

import SwiftUI
struct ExpenseCardView: View {
    var body: some View {
        HStack {
            Image(systemName: "fork.knife")
                .frame(width: 44, height: 44)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Food")
                    .font(.headline)
                    .bold()
                Text("02/10/2025 09:46")
                    .font(.caption)
                    .foregroundColor(.blue.opacity(0.8))
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 6) {
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.green.opacity(0.7))
                        .frame(width: 10, height: 10)
                    Text("75% Need")
                        .font(.caption2)
                        .foregroundColor(.gray)
                    
                    Circle()
                        .fill(Color.red.opacity(0.7))
                        .frame(width: 10, height: 10)
                    Text("25% Want")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                
                Text("Rp 50.000")
                    .foregroundColor(.blue)
                    .font(.subheadline)
                    .bold()
            }
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.black)
                .padding(.leading, 8)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.blue.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ZStack {
        Color(uiColor: .systemGroupedBackground).ignoresSafeArea()
        ExpenseCardView()
            .padding()
    }
}
