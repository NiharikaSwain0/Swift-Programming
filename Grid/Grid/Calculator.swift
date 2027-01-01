//
//  Calculator.swift
//  MyApp
//
//  Created by Niharika Swain on 02/12/26.
//
import SwiftUI
struct NumberButtonView: View {
    var numberValue : String
    var backgroundColor : Color = .gray
    var body: some View {
        Button {
            
        } label: {
            Text(numberValue)
                .font(.title)
                .foregroundStyle(.white)
                .padding()
                .frame(width:50, height:50)
                .background(backgroundColor)
                .clipShape(.circle)
        }
    }
}
struct calculator: View {
    var body: some View {
        VStack {
            Spacer()
            Grid {
                GridRow{
                    SymbolButtonView(symbol: "delete.backward")
                    SymbolButtonView(symbol: "plus.forwardslash.minus")
                    SymbolButtonView(symbol: "percent")
                    SymbolButtonView(symbol: "divide")
                }
                GridRow {
                    NumberButtonView(numberValue: "7")
                    NumberButtonView(numberValue: "8")
                    NumberButtonView(numberValue: "9")
                    SymbolButtonView(symbol: "multiply")
                }
                GridRow {
                    NumberButtonView(numberValue: "4")
                    NumberButtonView(numberValue: "5")
                    NumberButtonView(numberValue: "6")
                    SymbolButtonView(symbol: "minus")
                }
                GridRow {
                    NumberButtonView(numberValue: "1")
                    NumberButtonView(numberValue: "2")
                    NumberButtonView(numberValue: "3")
                    SymbolButtonView(symbol: "minus")
                }
                GridRow {
                    NumberButtonView(numberValue: "C")
                    NumberButtonView(numberValue: "0")
                    NumberButtonView(numberValue: ".")
                    SymbolButtonView(symbol: "minus")
                }
            }
        }
    }
}
struct SymbolButtonView: View {
            var symbol: String
            var backgroundColor: Color = .orange
            
            var body: some View {
                Button {
                    
                } label : {
                    Image(systemName: symbol)
                        .font(.title)
                        .bold()
                        .foregroundStyle(.white)
                        .padding()
                        .frame(width: 50, height:50)
                        .background(backgroundColor)
                        .clipShape(.circle)
                }
            }
        }


#Preview {
    calculator()
    
    
}
