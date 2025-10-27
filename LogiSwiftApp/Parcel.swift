//
//  Parcel.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//


import Foundation
import SwiftData

@Model
final class Parcel {
    var name: String
    var weight: Double
    var stop: Stop?

    init(name: String, weight: Double, stop: Stop? = nil) {
        self.name = name
        self.weight = weight
        self.stop = stop
    }
}
