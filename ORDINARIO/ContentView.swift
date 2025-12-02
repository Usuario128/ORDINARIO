//
//  ContentView.swift
//  ORDINARIO
//
//  Created by win603 on 01/12/25.
//

import SwiftUI

struct ContentView: View {
    
    @State var listaVM: [Lista] = ListaViewModel().getLista()
    
    var body: some View {
        VStack {
            
            Text("Lista de Personajes")
            ScrollView() {
                ForEach(listaVM , id: \.uuid) { lista in
                    VStack {
                        CardView(name: lista.name, age: lista.age, gender: lista.gender, race: lista.race, img: lista.img, quote: lista.quote)
                            .padding(.trailing)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(15)
                            .padding(4)
                            .listRowInsets(EdgeInsets())
                    }
                    
                }.onDelete { (indexSet) in
                    self.listaVM.remove(atOffsets: indexSet)
                }
            }.listStyle(PlainListStyle())

            
        
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
