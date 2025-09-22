//
//  ContentView.swift
//  converter
//
//  Created by Student on 9/18/25.
//

import SwiftUI

struct ContentView: View {
    @State private var fahrenheit = 32.0
    var conversion: Double {
        let conversion = ((fahrenheit - 32.0) / (9/5))
        return conversion
    }
    var body: some View {
        Form {
            Section {
                TextField("Fahrenheit", value: $fahrenheit, format: .number)
                    .keyboardType(.numberPad)
            }
            Section {
                Text(conversion, format: .number)
            }
        }
        
    }
}

#Preview {
    ContentView()
}
