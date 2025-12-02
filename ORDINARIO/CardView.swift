//
//  CardView.swift
//  ORDINARIO
//
//  Created by win603 on 01/12/25.
//

import SwiftUI

struct CardView: View {

    var name: String
    var age: Int
    var gender: String
    var race: String
    let img: String
    var quote: String
    
    var body: some View {
        HStack {
            Image(img)
                .resizable()
                //.scaledToFit()
                .frame(width: 120, height: 100)
                
                .padding(.horizontal)
            
            
            
            VStack(alignment: .leading, spacing: 0 ){
                
                Text(name)
                    .foregroundColor(Color.black)
                    .font(.headline)
                    .padding(.bottom)

            }
        }.onAppear(){print(name)}
    }
}


struct CardView_Previews: PreviewProvider {
    static var previews: some View {
        CardView(name:"Tanjiro Kamado",age:16, gender:"Male", race: "Human", img:"tanjiro", quote:"Work at it. All I can do is work hard! That´s the story of my life!")
    }
}
