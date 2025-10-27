//
//  FarmingInput.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//
import Foundation
import SwiftData

@Model
final class FarmingInput {
    var name: String
    var quantity: Int
    
    var stop: Stop?

    init(name: String, quantity: Int, stop: Stop? = nil) {
        self.name = name
        self.quantity = quantity
        self.stop = stop 
    }
}
