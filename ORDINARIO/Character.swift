//
//  Character.swift
//  ORDINARIO
//
//  Created by win603 on 01/12/25.
//

import Foundation

struct Character: Decodable {
    let count: Int
    let next: String
    let previous: String?
    let results: [Results]
    
    struct Results: Decodable, Hashable{
        let name: String
        let url: String
    }
    
}
