//
//  Lista.swift
//  ORDINARIO
//
//  Created by win603 on 01/12/25.
//

import Foundation

struct Lista : Identifiable {
        
    let id: Int
    let uuid: UUID = UUID()
    let name: String
    let age: Int
    let gender: String
    let race: String
    let img: String
    let quote: String

}
