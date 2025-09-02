//
//  ContentView.swift
//  time conversion
//
//  Created by Vitor Grangeia on 09/06/25.
//

import SwiftUI

struct ContentView: View {
    @State private var inputValue = 0.0
    @State private var inputUnit = "Seconds"
    @State private var outputUnit = "Minutes"
    
    let units = ["Seconds", "Minutes", "Hours", "Days"]
    
    var convertedValue: Double {
        // Converter para segundos primeiro
        let valueInSeconds: Double
        switch inputUnit {
        case "Minutes":
            valueInSeconds = inputValue * 60
        case "Hours":
            valueInSeconds = inputValue * 3600
        case "Days":
            valueInSeconds = inputValue * 86400
        default:
            valueInSeconds = inputValue
        }
        
        // Converter de segundos para unidade de saída e retornar
        switch outputUnit {
        case "Minutes":
            return valueInSeconds / 60
        case "Hours":
            return valueInSeconds / 3600
        case "Days":
            return valueInSeconds / 86400
        default:
            return valueInSeconds
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Enter a value") {
                    TextField("Value", value: $inputValue, format: .number)
                        .keyboardType(.decimalPad)
                }
                
                Section("From unit") {
                    Picker("Input Unit", selection: $inputUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("To unit") {
                    Picker("Output Unit", selection: $outputUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Result") {
                    Text(convertedValue.formatted())
                }
            }
            .navigationTitle("Time Converter")
        }
    }
}

#Preview {
    ContentView()
}
