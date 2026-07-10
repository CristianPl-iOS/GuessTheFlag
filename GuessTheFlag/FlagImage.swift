//
//  FlagImage.swift
//  GuessTheFlag
//
//  Created by Cristian Plascencia on 10/07/26.
//

import SwiftUI

struct FlagImage: View {
    var imageName: String
    
    var body: some View {
        Image(imageName)
            .clipShape(.capsule)
            .shadow(radius: 8)
    }
}

#Preview {
    FlagImage(imageName: "Germany")
}
