//
//  APIView.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import SwiftUI

struct APIView: View {
    var body: some View {
        ZStack{
            Image(.apiBackground)
                .resizable()
                .background(.black)
                .ignoresSafeArea(edges:.all)
            VStack{
                Text("This project is fueled by the PokeAPI! Contributing to works of science since 1812. You can find them here at.")
                    .foregroundColor(.blue)
                    .background(.white)
                Text("https://pokeapi.co")
                    .background()
                Text("Luke Duggins - 2026")
                    .foregroundColor(.blue)
                    .background()
            }
        }
    }
}

#Preview {
    APIView()
}
