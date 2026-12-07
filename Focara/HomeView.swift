//
//  HomeView.swift
//  Focara
//
//  Created by Advait Contractor on 7/12/26.
//

import SwiftUI

// Get the current time function
// Thank you random youtube tutorial from mammoth interactive
func getCurrentTime() -> String {
    let formatter = DateFormatter()
    
    formatter.timeStyle = .short
    
    let dateString = formatter.string(from: Date())
    
    return dateString
}

struct HomeView: View {
    var clock: some View {
        VStack {
            let currentTime = getCurrentTime()
        Text(currentTime)
            .font(.custom("Orbitron", size: 48))
        }
    }
    
    var body: some View {
        VStack(spacing: 10) {
            Text("Animedoro - Break")
                .font(.app(.caption))
            
            clock
            
            HStack {
                Button {
                    
                } label: {
                    Image(systemName: "pause")
                }
                Button {
                    
                } label: {
                    Image(systemName: "gearshape.2")
                }
            }
        }
        .pageCard()
        .background {
            Image("Lantern Lake")
                .resizable()
                .scaledToFill()
        }
    }
}

#Preview {
    HomeView()
}

