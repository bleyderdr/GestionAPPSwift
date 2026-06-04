//
//  CashFlowView.swift
//  GestionAPP
//
//  Created by Bladimir Salinas on 3/06/26.
//

import SwiftUI
//import SwiftData

struct CashFlowView: View {
    //    @Environment(\.modelContext) private var modelContext
    //    @Query private var items: [Item]
    
    //    var body: some View {
    //
    //}
    
    var body: some View {
//        NavigationStack {
            
                VStack {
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
                    .padding(.bottom, 5)
                    .padding(.top)
                }
//            ZStack(alignment: .bottomTrailing) {
//                NavigationLink {
//                    NewMovementView()
//                } label: {
//                    Image(systemName: "plus")
//                        .font(.h1Bold)
//                        .foregroundStyle(Color.white)
//                        .frame(width: 65, height: 65)
//                        .background(Color.blue)
//                        .clipShape(Circle())
//                        .shadow(radius: 5)
//                }
//                .padding(.trailing, 20)
//                .padding(.bottom, 20)
//            }
        }
        
        
        
        //        NavigationSplitView {
        //            List {
        //                ForEach(items) { item in
        //                    NavigationLink {
        //                        Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
        //                    } label: {
        //                        Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
        //                    }
        //                }
        //                .onDelete(perform: deleteItems)
        //            }
        //            .toolbar {
        //                ToolbarItem(placement: .navigationBarTrailing) {
        //                    EditButton()
        //                }
        //                ToolbarItem {
        //                    Button(action: addItem) {
        //                        Label("Add Item", systemImage: "plus")
        //                    }
        //                }
        //            }
        //        } detail: {
        //            Text("Select an item")
        //        }
        //    }
        //
        //    private func addItem() {
        //        withAnimation {
        //            print("Ejecuntando")
        //            let newItem = Item(timestamp: Date())
        //            modelContext.insert(newItem)
        //        }
        //    }
        //
        //    private func deleteItems(offsets: IndexSet) {
        //        withAnimation {
        //            for index in offsets {
        //                modelContext.delete(items[index])
        //            }
        //        }
        //    }
    
}

#Preview {
    CashFlowView()
//        .modelContainer(for: Item.self, inMemory: true)
}
