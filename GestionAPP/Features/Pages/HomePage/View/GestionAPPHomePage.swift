//
//  GestionAPPHomePage.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 2/06/26.
//

import SwiftUI

import SwiftUI
import SwiftData

struct GestionAPPHomePage: View {
    
    var body: some View {
        
        ScrollView(.vertical ,showsIndicators: false) {
            VStack(alignment: .leading,spacing: ASSpacing.large) {
                
                WelcomeHeader()
                BalanceCardView()
                CashFlowView()
            }
            
            .padding()
        }
        .background(Color.grey250)
        
    }
}


private struct WelcomeHeader: View {
    
    @State private var nombre = "Bladimir"
    
    var body: some View {
        HStack(alignment: .top){
            VStack(alignment: .leading) {
                Text("¡Hola,\(nombre)!")
                    .font(.h3Medium)
                    .padding(.bottom ,1)
                Text("Resumen de tus finanzas")
                    .padding(.vertical, 1)
                    .font(.mediumMedium)
                    .foregroundStyle(Color.grey700)
                
            }
            
            Spacer()
            VStack {
                Image(systemName: "bell")
                    .resizable()
                    .frame(width: 20, height: 22)
            }
            .padding(8)
        }
        
    }
}

#Preview {
    GestionAPPHomePage()
}
