//
//  BalanceCardView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//

import SwiftUI

struct BalanceCardView: View {
    @State var balance: Int = 1250000
    @State var ingreso: Int = 2000000
    @State var gasto: Int = 750000
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top){
                VStack(alignment: .leading, spacing: ASSpacing.zero) {
                    Text("Saldo Total")
                        .font(.h4SemiBold)
                        .foregroundStyle(Color.white)
                    Text("$\(balance)")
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
                    
                    Text("\(ingreso)")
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
                    
                    Text("\(gasto)")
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
