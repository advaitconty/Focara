//
//  WelcomeView.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import SwiftUI


struct WelcomeView: View {
    @State var animationState: Int = 3
    @State var username: String = ""
    @State var usernameNotEmpty: Bool = false
    
    
    // Page 1 View
    var one: some View {
        VStack {
            Text("Focara")
                .font(.title)
            Text("Focus, reborn.")
                .font(.callout)
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        withAnimation {
                            animationState = 2
                        }
                    }
                }
            
            if animationState == 2 {
                Button {
                    withAnimation {
                        animationState = animationState + 1
                    }
                } label: {
                    Image(systemName: "arrow.right")
                    Text("Next")
                }
                .transition(.blurReplace)
            }
        }
        .pageCard()
    }
    
    // Page 2
    var two: some View {
        VStack {
            Text("Before we start, _what's your name?_")
            TextField("James...", text: $username)
                .frame(maxWidth: 250)
                .onChange(of: username) {
                    if username.isEmpty {
                        withAnimation {
                            usernameNotEmpty = false
                        }
                    } else {
                        withAnimation {
                            usernameNotEmpty = true
                        }
                    }
                }
            if usernameNotEmpty {
                Button {
                    
                } label: {
                    Image(systemName: "arrow.right")
                    Text("Next")
                }
                .transition(.blurReplace)
            }
        }
        .pageCard()
    }
    
    var body: some View {
        ZStack {
            if animationState == 1 || animationState == 2 {
                one
            } else if animationState == 3 {
                two
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image("Roselight")
                .resizable()
                .scaledToFill()
        }
        .ignoresSafeArea()
        .frame(minWidth: 720, minHeight: 480)
    }
}

private extension View {
    func pageCard() -> some View {
        self
            .padding(30)
            .glassEffect(.regular, in: .rect(cornerRadius: 24))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .transition(.asymmetric(insertion: .move(edge: .trailing),
                                    removal: .move(edge: .leading)))
    }
}

#Preview {
    WelcomeView()
}
