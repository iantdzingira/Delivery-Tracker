//
//  SharedData.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 20/10/2025.
//
import SwiftUI
import Combine

class SharedData: ObservableObject {
    @Published var message = ""
}

struct ContentView: View {
    @StateObject private var data = SharedData()

    var body: some View {
        NavigationStack {
            VStack {
                TextField("Type something...", text: $data.message)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                NavigationLink("Ian's View") {
                    SecondView(data: data)
                }
                .buttonStyle(.borderedProminent)
                .padding()

                Spacer()
            }
            .navigationTitle("First View")
        }
    }
}  

struct SecondView: View {
    @ObservedObject var data: SharedData

    var body: some View {
        VStack {
            Text("Live text: \(data.message)")
                .font(.headline)
        }
        .padding()
        .navigationTitle("Pride's View")
    }
}
#Preview{
    ContentView()
}
