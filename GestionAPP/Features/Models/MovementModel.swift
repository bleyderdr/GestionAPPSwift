//
//  MovementModel.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//
import Foundation
import SwiftData

enum MovementType: String, Codable, CaseIterable {
    case income 
    case expense
}

enum CategoryMovement: String, Codable, CaseIterable {
    case food
    case transport
    case entertainment
    case shopping
    case salary
    case freelance
    case other 
}

@Model
class MovementModel {
    var concept: String
    var value: Double?
    var date: Date
    var type: MovementType
    var category: CategoryMovement
    
    init(concept: String, value: Double? = nil, date: Date, type: MovementType, category: CategoryMovement) {
        self.concept = concept
        self.value = value
        self.date = date
        self.type = type
        self.category = category
    }
}
