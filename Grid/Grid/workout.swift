//
//  workout.swift
//  MyApp
//
//  Created by Niharika Swain on 02/12/26.
//


import SwiftUI

struct WorkoutCard: View {
    var body: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.green.opacity(0.3))
                    .frame(width: 60, height: 60)
                Image(systemName: "figure.pool.swim")
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                
            }
            VStack(alignment: .leading) {
                Text("Swimming")
                    .font(.headline)
                    .bold()
                HStack {
                    Text("Strength")
                        .font(.subheadline)
                        .bold()
                        .foregroundStyle(.secondary)
                    Circle()
                        .fill(.secondary)
                        .frame(width: 5, height: 5)
                    Text("25 min")
                        .font(.subheadline)
                        .bold()
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Button {
                //
            } label: {
                Text("Start")
            }
            .buttonStyle(.borderedProminent)

        }
        .padding()
        .background(.quaternary)
        .clipShape(.rect(cornerRadius: 12))
    }
}


#Preview {
    WorkoutCard()
}
