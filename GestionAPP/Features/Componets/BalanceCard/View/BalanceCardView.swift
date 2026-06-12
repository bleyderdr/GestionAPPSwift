//
//  BalanceCardView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//

import SwiftUI
import SwiftData

struct BalanceCardView: View {
    
    // 1. Obtenemos TODOS los movimientos (1 sola consulta es más rápida)
        @Query var allMovements: [MovementModel]
        
        // 2. Filtramos usando arreglos normales de Swift (A prueba de fallos)
        var ingresos: [MovementModel] {
            allMovements.filter { $0.type == .income }
        }
        
        var gastos: [MovementModel] {
            allMovements.filter { $0.type == .expense }
        }

        var totalIngresos: Double {
            ingresos.reduce(0) { $0 + ($1.value ?? 0) }
        }

        var totalGastos: Double {
            gastos.reduce(0) { $0 + ($1.value ?? 0) }
        }

        var balance: Double {
            totalIngresos - totalGastos
        }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top){
                VStack(alignment: .leading, spacing: ASSpacing.zero) {
                    Text("Saldo Total")
                        .font(.h4SemiBold)
                        .foregroundStyle(Color.white)
                    Text(balance , format: .currency(code: "COP"))
                        .font(.h2Bold)
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    
                }
                .frame(maxWidth: .infinity)
                
                Image(systemName: "wallet.bifold.fill")
                    .resizable()
                    .padding(7)
                    .frame(width: 40, height: 40)
                    .background(Color.white)
                    .foregroundStyle(Color.greenColor)
                    .clipShape(RoundedRectangle(cornerRadius: ASSpacing.medium))
                
            }
            .padding()
            .background(Color.greenColor)
            
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Ingresos")
                        .foregroundStyle(Color.grey600)
                    
                    Text(totalIngresos, format: .currency(code: "COP"))
                        .font(.h4Bold)
                        .foregroundStyle(Color.green)
                    
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                
                Spacer()
                
                Divider()
                    .frame(height: 50)
                Spacer()
                
                VStack(alignment: .leading) {
                    Text("Gastos")
                        .foregroundStyle(Color.grey600)
                    
                    Text(totalGastos, format: .currency(code: "COP"))
                        .font(.h4Bold)
                        .foregroundStyle(Color.red)
                        
                }
                .padding(.leading, 10)
                .frame(maxWidth: .infinity, alignment: .leading)
                
            }
            .padding()
            .background(Color.white)
            
            
            
            
        }
        .clipShape(RoundedRectangle(cornerRadius: ASSpacing.medium))
    }
        
        
}

#Preview {
    BalanceCardView()
}
