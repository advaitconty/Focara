//
//  WelcomeView.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import SwiftUI


struct WelcomeView: View {
    @State var animationState: Int = 1
    @State var username: String = ""
    @State var usernameNotEmpty: Bool = false
    @State var preferredPomodoroStyle: PomodoroStyle = .pomodoro
    @Binding var userData: UserData
    @Binding var finishedSetup: Bool
    
    // Page 1 View
    var one: some View {
        VStack {
            Text("Focara")
                .font(.app(.title))
            Text("Focus, reborn.")
                .font(.app(.callout))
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
                        .font(.app(.body))
                }
                .transition(.blurReplace)
                .keyboardShortcut(.defaultAction)
            }
        }
        .pageCard()
    }
    
    // Page 2
    var two: some View {
        VStack {
            Text("Before we start, _what's your name?_")
                .font(.app(.title2))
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
                .onSubmit {
                        guard !username.isEmpty else { return }
                        withAnimation { animationState += 1 }
                    }
            HStack {
                Button {
                    withAnimation {
                        animationState = animationState - 1
                    }
                } label: {
                    Image(systemName: "arrow.left")
                    Text("Back")
                        .font(.app(.body))
                }
                .transition(.blurReplace)
                
                if usernameNotEmpty {
                    
                    Button {
                        withAnimation {
                            animationState = animationState + 1
                        }
                    } label: {
                        Image(systemName: "arrow.right")
                        Text("Next")
                            .font(.app(.body))
                    }
                    .transition(.blurReplace)
                    .keyboardShortcut(.defaultAction)
                }
            }
        }
        .pageCard()
    }
    
    // Custom segmented picker for page 3
    func pickerOption(text: String, selectedOption: PomodoroStyle) -> some View {
        VStack {
            if preferredPomodoroStyle == selectedOption {
                Button {
                    withAnimation {
                        preferredPomodoroStyle = selectedOption
                    }
                } label: {
                    Image(systemName: selectedOption.icon)
                    Text(text)
                        .font(.app(.body))
                }
                .buttonStyle(.borderedProminent)
                .transition(.blurReplace)
            } else {
                Button {
                    withAnimation {
                        preferredPomodoroStyle = selectedOption
                    }
                } label: {
                    Image(systemName: selectedOption.icon)
                    Text(text)
                        .font(.app(.body))
                }
                .buttonStyle(.bordered)
                .transition(.blurReplace)
            }
            
        }
    }
    
    // Page 3
    var three: some View {
        VStack  {
            Text("Finally, what's your _preferred pomodoro style?_")
                .font(.app(.title2))
            VStack {
                HStack {
                    pickerOption(text: "Pomodoro", selectedOption: .pomodoro)
                    pickerOption(text: "Animedoro", selectedOption: .animedoro)
                    pickerOption(text: "Countdown", selectedOption: .countdown)
                }
                HStack {
                    pickerOption(text: "52/17", selectedOption: .fiftytwo17)
                    pickerOption(text: "Ultradian", selectedOption: .ultradian)
                    pickerOption(text: "Flowtime", selectedOption: .flowtime)
                    pickerOption(text: "Microsprint", selectedOption: .microsprint)
                }
            }
            .padding()
            
            Text(preferredPomodoroStyle.description)
                .contentTransition(.numericText())
                .font(.app(.caption))
                .frame(maxWidth: 340)
            
            HStack {
                
                Button {
                    withAnimation {
                        animationState = animationState - 1
                    }
                } label: {
                    Image(systemName: "arrow.left")
                    Text("Back")
                        .font(.app(.body))
                }
                .transition(.blurReplace)
                Button {
                    withAnimation {
                        userData.onboarded = true
                        finishedSetup = true
                    }
                } label: {
                    Image(systemName: "checkmark")
                    Text("Finish Setup")
                        .font(.app(.body))
                }
                .keyboardShortcut(.defaultAction)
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
            } else if animationState == 4 {
                three
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image("Roselight")
                .resizable()
                .scaledToFill()
                .blur(radius: animationState >= 2 ? 0.0 : 10.0)
        }
        .ignoresSafeArea()
        .frame(minWidth: 720, minHeight: 480)
        .transition(.blurReplace)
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
    WelcomeView(userData: .constant(UserData()), finishedSetup: .constant(false))
        .font(.app(.body))
}
