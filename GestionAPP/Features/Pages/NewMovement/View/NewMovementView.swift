//
//  NewMovementView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//

import SwiftUI
import SwiftData

struct NewMovementView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    
    @State private var concept: String = ""
    @State private var value: Double? = nil
    @State private var date: Date = .now
    @State private var type: MovementType = .income
    @State private var category: CategoryMovement = .other
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TypeMovementButon(selectedType: $type)
                }
                Section {
                    movementData(concept: $concept,
                                 value: $value,
                                 date: $date,
                                 type: $type,
                                 category: $category)
                }
            }
            .navigationTitle("Nuevo movimiento")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancelar"){
                        dismiss()
                    }
                    
                }
                ToolbarItem(placement: .topBarTrailing) {
                    if !concept.isEmpty && value != 0{
                        Button("Guardar"){
                            save()
                        }
                    } else {
                        Button("Guardar"){
                            
                        }.disabled(true)
                    }
                }
            }
        }
    }
    private func save() {
        let nuevo = MovementModel(
            concept: concept,
            value: value,
            date: date,
            type: type,
            category: category
        )
        modelContext.insert(nuevo)
        dismiss()
    }
}
    
private struct movementData: View {
    
    @Binding var concept: String
    @Binding var value: Double?
    @Binding var date: Date
    @Binding var type: MovementType
    @Binding var category: CategoryMovement
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Descripcion")
            TextField("EJ: Almuerzo con amigos", text: $concept)
                .padding(.horizontal, 8)
                .padding(.vertical, 12)  // ← ajusta este valor
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color(.systemGray4), lineWidth: 0.5)
                )
        }
        
        VStack(alignment: .leading) {
            Text("Valor")
            TextField("$ 0", value: $value, format: .number)
                .keyboardType(.decimalPad)
                .padding(.horizontal, 8)
                .padding(.vertical, 12)  // ← ajusta este valor
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color(.systemGray4), lineWidth: 0.5)
                )
        }
        VStack(alignment: .leading) {
            Text("Categoría")
            Menu {
                ForEach(CategoryMovement.allCases, id: \.self) { cat in
                    Button {
                        category = cat
                    } label: {
                        Label(EstiloIcon.nameFor(cat), systemImage: EstiloIcon.iconFor(cat))
                    }
                }
            } label: {
                HStack {
                    Image(systemName: EstiloIcon.iconFor(category))
                        .font(.system(size: 20))
                        .foregroundStyle(Color(EstiloIcon.colorFor(category)))
                        .frame(width: 44, height: 44)
                        .background(Color.orange.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    Text(EstiloIcon.nameFor(category))
                        
                    
                    Spacer()
                    
                    Image(systemName: "chevron.down")
                        .foregroundStyle(Color.secondary)
                        .font(.system(size: 14))
                }
                .padding(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(.systemGray5), lineWidth: 0.5)
                )
            }
            .buttonStyle(.plain)
        }
        
        VStack(alignment: .leading) {
            Text("Fecha")
            HStack {
                Image(systemName: "calendar")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(Color.gray)
                
                DatePicker("", selection: $date, in: ...Date.now, displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .labelsHidden()
            }
            .padding(10)
            .background(Color(.systemBackground))
            .frame(maxWidth: .infinity, alignment: .leading)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.systemGray5), lineWidth: 0.5)
            )
        }
        
    }
    
}

struct EstiloIcon {
    static func colorFor(_ category: CategoryMovement) -> Color {
        switch category {
        case .food:          return .orange
        case .transport:     return .blue
        case .entertainment: return .purple
        case .shopping:      return .pink
        case .salary:        return .green
        case .freelance:     return .teal
        case .other:         return .gray
        }
    }
    static func iconFor(_ category: CategoryMovement) -> String {
        switch category {
        case .food:          return "fork.knife"
        case .transport:     return "car.fill"
        case .entertainment: return "gamecontroller.fill"
        case .shopping:      return "bag.fill"
        case .salary:        return "banknote.fill"
        case .freelance:     return "laptopcomputer"
        case .other:         return "ellipsis.circle.fill"
        }
    }
    static func nameFor(_ category: CategoryMovement) -> String {
        switch category {
        case .food:          return "Comida"
        case .transport:     return "Transporte"
        case .entertainment: return "Entretenimiento"
        case .shopping:      return "Compras"
        case .salary:        return "Salario"
        case .freelance:     return "freelance"
        case .other:         return "Otros"
        }
    }
}

private struct TypeMovementButon: View {
    
    @Binding var selectedType: MovementType
    
    var body: some View {
        HStack(alignment: .center,spacing: 0) {
            HStack {
                Button {
                    selectedType = .income
                    
                } label: {
                    HStack{
                        Image(systemName: "arrow.up.circle")
                            .foregroundStyle(Color.green)
                        Text("Ingreso")
                            .foregroundStyle(Color.green)
                    }
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity ,alignment: .center)
            .background(selectedType == .income ? Color.grey100 : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: ASRadius.medium))
            
            
            Divider()
                .padding(.horizontal)
                .frame(height: 40)
            
            HStack {
                Button {
                    selectedType = .expense
                    
                } label: {
                    HStack {
                        Image(systemName: "arrow.down.circle")
                            .foregroundStyle(Color.red)
                        Text("Gasto")
                            .foregroundStyle(Color.red)
                    }
                }
                .buttonStyle(.plain)
            }
            
            .frame(maxWidth: .infinity,maxHeight: .infinity ,alignment: .center)
            .background(selectedType == .expense ? Color.grey100 : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: ASRadius.medium))
        }
        
    }
}


#Preview {
    NewMovementView()
}
