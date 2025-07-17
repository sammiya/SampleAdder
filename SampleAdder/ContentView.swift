//
//  ContentView.swift
//  SampleAdder
//
//  Created by sammiya on 2025/07/17.
//

import SwiftUI

struct ContentView: View {
    @State private var firstNumber = ""
    @State private var secondNumber = ""
    
    var sum: Int {
        let first = Int32(firstNumber) ?? 0
        let second = Int32(secondNumber) ?? 0
        return Int(swiftAddIntNative(first, second))
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("数値を入力してください")
                .font(.title2)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing: 15) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("1つ目の数値")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    TextField("数値を入力", text: $firstNumber)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.numberPad)
                }
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("2つ目の数値")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    TextField("数値を入力", text: $secondNumber)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.numberPad)
                }
            }
            .padding(.horizontal)
            
            Divider()
                .padding(.vertical)
            
            VStack(spacing: 10) {
                HStack(spacing: 10) {
                    Text("合計:")
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("\(sum)")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                }
                
                Text("(C++ネイティブ関数を使用)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
