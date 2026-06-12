//
//  TabsView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 2/06/26.
//

import SwiftUI

struct TabsView: View {
    
    
    
    var body: some View {
        NavigationStack {
            TabView {
                
                ZStack(alignment: .bottomTrailing) {
                    GestionAPPHomePage()
                    
                    NavigationLink {
                        NewMovementView()
                    } label: {
                        Image(systemName: "plus")
                            .font(.h1Regular)
                            .foregroundStyle(Color.white)
                            .frame(width: 65, height: 65)
                            .background(Color.blue)
                            .clipShape(Circle())
                            .shadow(radius: 5)
                    }
                    .padding(.trailing, 20)
                    .padding(.bottom, 20)
                    
                    
                    
                }
                .tabItem {
                    VStack {
                        Image(systemName: "house.fill")
                            .background(Color.white)
                        Text("Inicio")
                            .font(.extraSmallRegular)
                    }
                }
                
                StatisticsPageView()
                    .tabItem {
                        VStack {
                            Image(systemName: "chart.bar.xaxis")
                            
                            Text("Estadisticas")
                                .font(.extraSmallRegular)
                        }
                    }
                SettingsPageView()
                    .tabItem {
                        VStack {
                            
                            Image(systemName: "gearshape.fill")
                            Text("Ajustes")
                                .font(.extraSmallRegular)
                        }
                    }
            }
        }
    }
}


