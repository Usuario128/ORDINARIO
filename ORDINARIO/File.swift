//
//  File.swift
//  ORDINARIO
//
//  Created by win603 on 01/12/25.
//


import Foundation
import Combine
import SwiftUI


class CharactersListViewModel : ObservableObject {
    @Published var characters: Characters
    
    init(){
        self.characters = Characters( content : [])
    }
    
    func getCharactersList(){
        let endPoint : String = "https://www.demonslayer-api.com/api/v1/characters"
               
           guard let apiURL = URL(string: endPoint) else{
               fatalError("Url no válida o no definida")
           }
            var urlRequest = URLRequest(url: apiURL)
            
            //Especificar tipo de contenido: XML, JSON, String,etc.
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")

            //Mencionar tipo de método GET, POST, PUT, PATCH, DELETE
            urlRequest.httpMethod = "GET"
        
        let session = URLSession.shared
                
            let task = session.dataTask(with: urlRequest, completionHandler: { data, response, error -> Void in
                
                if let errorDelServidor = error {
                    print("Error: " + errorDelServidor.localizedDescription)
                    return
                }
                
                guard let response = response as? HTTPURLResponse else {
                    print("Error: Incapaz de conectar o recibir respuesta del servidor")
                    return
                }
                
                
                if response.statusCode == 200 {
                    
                    guard let data = data else {
                        print("Respuesta vacía")
                        return
                    }
                    
                    
                  DispatchQueue.main.async {
                      do {
                          let decoded = try JSONDecoder().decode(Characters.self, from: data)
                     
                          self.characters = decoded
                      } catch let error {
                          print("Error al decodificar JSON \(error)")
                          return
                      }
                  }
                 

                   
                }else{
                    print("Status diferente a 200. Ejemplos: 500 - Internal server error, 400 - Not found , etc.")
                    return
                }
                
            })
            task.resume()
            

    }
}

struct Characters: Decodable {
    let content: [Content]
    
    struct Content: Decodable, Hashable{
        let name: String
        let age: Int
        let gender: String
        let race: String
        let img: String
        let quote: String
    }
    
}


struct File: View {
    @StateObject var characterList = CharactersListViewModel()
    
    var body: some View {
        VStack {
           
            List(){
                ForEach(characterList.characters.content, id: \.self){  charaters in
                    
                    HStack{
                        VStack{
                            
                            Text("Name: \(charaters.name)")
                            Text("Gender: \(charaters.gender)")
                            Text("Race: \(charaters.race)")
                            Text("Age: \(charaters.age)")
                            
                        }
                        AsyncImage(url: URL(string: charaters.img))
                        
                    
                           
                        
                    }
                    Text("\(charaters.quote)").bold()
                }
            }
        }
        .padding()
        .onAppear(){
            characterList.getCharactersList()
        }
    }
}

#Preview {
    File()
}
