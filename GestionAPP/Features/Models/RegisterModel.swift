//
//  RegisterModel.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//

import SwiftUI
import SwiftData

enum MovementType {
    case income
    case expense
}

enum Category: String, Codable {
    case food
    case transport
    case entertainment
    case shopping
}

//@Model
//class RegisterModel {
//    var concept: String
//    var value: Double
//    var fecha: Date
//    var type: MovementType
//    var category: Category
//    
//    init(concept: String, value: Double, fecha: Date, type: MovementType, category: Category) {
//        self.concept = concept
//        self.value = value
//        self.fecha = fecha
//        self.type = type
//        self.category = category
//    }
//}
