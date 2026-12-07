//
//  PageCard.swift
//  Focara
//
//  Created by Advait Contractor on 7/12/26.
//

import SwiftUI


extension View {
    func pageCard() -> some View {
        self
            .padding(30)
            .glassEffect(.regular, in: .rect(cornerRadius: 24))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .transition(.asymmetric(insertion: .move(edge: .trailing),
                                    removal: .move(edge: .leading)))
    }
}

