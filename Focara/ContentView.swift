//
//  ContentView.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query var userData: [UserData]
    @Environment(\.modelContext) var modelContext
    @State var ramUserData: UserData = UserData()
    @State var launchInProgress: Bool = true
    @State var finishedSetup: Bool = true


    func saveData() {
        if let stored = userData.first {
            stored.copyValues(from: ramUserData)
        } else {
            finishedSetup = false
            let new = UserData()
            new.copyValues(from: ramUserData)
            modelContext.insert(new)
        }
        do {
            try modelContext.save()
        } catch {
            print("error saving user data: \(error)")
        }
    }

    var body: some View {
        VStack {
            if finishedSetup {
                VStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Text("Hello, world!")
                }
                .transition(.blurReplace)
            } else {
                WelcomeView(userData: $ramUserData, finishedSetup: $finishedSetup)
            }
        }
        .onAppear {
            if let stored = userData.first {
                ramUserData.copyValues(from: stored)
            } else {
                saveData()
            }
            launchInProgress = false
            finishedSetup = ramUserData.onboarded
        }
        .onChange(of: ramUserData.allFields) {
            if !launchInProgress {
                saveData()
            }
        }
    }
}

#Preview(traits: .noTitleBar) {
    ContentView()
        .modelContainer(for: UserData.self, inMemory: true)
        .font(.app(.body))
}
