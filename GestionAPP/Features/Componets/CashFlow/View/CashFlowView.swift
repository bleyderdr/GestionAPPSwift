//
//  CashFlowView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//

import SwiftUI
import SwiftData

struct CashFlowView: View {
    
    @Query(sort: \MovementModel.date, order: .reverse) var movements: [MovementModel]
    @State private var category: CategoryMovement = .other
    
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        
        VStack(spacing: 0) {
            HStack {
                Text("Movimeintos Recientes")
                    .font(.h5Medium)
                Spacer()
                Text("Ver todos")
                    .font(.smallMedium)
                    .foregroundStyle(Color.blue)
                    .underline()
            }
            .padding(.horizontal)
            .padding(.bottom, ASSpacing.zero)
            .padding(.top, 7)
            
            LazyVStack {
                ForEach(movements) { movement in
                    HStack {
                    
                            ForEachView(movement: movement)
                        
                    }
//                    .swipeActions {
//                        Button(role: .destructive) {
//                            modelContext.delete(movement)
//                        } label: {
//                            Label("Eliminar", systemImage: "trash")
//                        }
//                    }
                    .contextMenu {
                            Button(role: .destructive) {
                                modelContext.delete(movement)
                            } label: {
                                Label("Eliminar", systemImage: "trash")
                            }
                        }
                    .padding(7)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: ASRadius.medium))
                    
                    
                }
                
            }
            .padding(.vertical)
//            .frame(height: 100 + CGFloat(movements.count) * 100)
            
        }
    }
//    private func deleteMovement(at offsets: IndexSet) {
//        for index in offsets {
//            modelContext.delete(movements[index])
//        }
//    }
}

private struct ForEachView: View {
    let movement: MovementModel
    var body: some View {
        HStack{
            Image(systemName: EstiloIcon.iconFor(movement.category))
                .font(.system(size: 20))
                .foregroundStyle(Color(EstiloIcon.colorFor(movement.category)))
                .frame(width: 44, height: 44)
                .background(Color.orange.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading, spacing: 0) {
                Text(movement.concept)
                Text(movement.category.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            VStack(alignment: .trailing){
                Text("\(movement.type == .income ? "+" : "-")$\((movement.value ?? 0), specifier: "%.2f")")
                    .foregroundStyle(movement.type == .income ? .green : .red)
            }
        }
    }
}

#Preview {
    CashFlowView()
        .modelContainer(for: MovementModel.self, inMemory: true)
}
