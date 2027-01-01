//
//  GaugeView.swift
//  Grid
//
//  Created by Niharika Swain on 02/12/26.
//

import SwiftUI

struct GaugeView: View {
    var currentSteps = 400.0
    var minSteps = 0.0
    var maxSteps = 1000.0
    
    var gradient : Gradient=Gradient(colors:[.red, .orange, .yellow, .green])
    var body: some View {
//        Text("Gauge View")
        VStack(alignment: .leading){
            //            Gauge(value: currentSteps, in: minSteps...maxSteps){
            //                Text("Steps Today")
            //            }currentValueLabel: {
            //                Text("\(Int(currentSteps))")
            //            }minimumValueLabel: {
            //                Text("\(Int(minSteps))")
            //            }maximumValueLabel: {
            //                Text("\(Int(maxSteps))")
            //            }
            //            .gaugeStyle(.accessoryLinearCapacity)
            //            .tint(gradient)
            //
            //            Gauge(value: currentSteps, in: minSteps...maxSteps){
            //                Text("Steps Today")
            //            }currentValueLabel: {
            //                Text("\(Int(currentSteps))")
            //            }minimumValueLabel: {
            //                Text("\(Int(minSteps))")
            //            }maximumValueLabel: {
            //                Text("\(Int(maxSteps))")
            //            }
            //            .gaugeStyle(.accessoryLinear)
            //            .tint(gradient)
            //
            //            Gauge(value: 800, in: minSteps...maxSteps){
            //                Text("Steps Today")
            //            }currentValueLabel: {
            //                Text("800")
            //            }minimumValueLabel: {
            //                Text("\(Int(minSteps))")
            //            }maximumValueLabel: {
            //                Text("\(Int(maxSteps))")
            //            }
            //            .gaugeStyle(.linearCapacity)
            //            .tint(gradient)
            
            Gauge(value: 35, in: 20...150){
                Text("Steps Today")
            }currentValueLabel: {VStack{
                Text("35").font(.system(size: 15))
                Text("ng/ml").font(.system(size: 10))
            }
            }minimumValueLabel: {
                Text("20")
            }maximumValueLabel: {
                Text("150")
            }
            .gaugeStyle(.accessoryCircular)
            .tint(gradient)
            .scaleEffect(2)
            
            //            Gauge(value: currentSteps, in: minSteps...maxSteps){
            //                Text("Steps Today")
            //            }currentValueLabel: {
            //                Text("\(Int(currentSteps))")
            //            }minimumValueLabel: {
            //                Text("\(Int(minSteps))")
            //            }maximumValueLabel: {
            //                Text("\(Int(maxSteps))")
            //            }
            //            .gaugeStyle(.accessoryCircularCapacity)
            //            .tint(gradient)
            //
            //            Gauge(value: currentSteps, in: minSteps...maxSteps){
            //                Text("Steps Today")
            //            }currentValueLabel: {
            //                Text("\(Int(currentSteps))")
            //            }minimumValueLabel: {
            //                Text("\(Int(minSteps))")
            //            }maximumValueLabel: {
            //                Text("\(Int(maxSteps))")
            //            }
            //            .gaugeStyle(.automatic)
            //            .tint(.green)
                    }
                    .padding()
    }
}

#Preview {
    GaugeView()
}
