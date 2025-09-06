//
//  ContentView.swift
//  TwitterCounter
//
//  Created by Al-attar on 03/09/2025.
//

import SwiftUI
import Presentation

struct ContentView: View {
    var body: some View {
        TweetCounterBuilder.build()
    }
}

#Preview {
    ContentView()
}
