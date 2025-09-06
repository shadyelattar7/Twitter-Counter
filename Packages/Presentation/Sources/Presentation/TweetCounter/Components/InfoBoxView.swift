//
//  InfoBoxView.swift
//  Presentation
//
//  Created by Al-attar on 05/09/2025.
//

import SwiftUI

// MARK: - Info Box
struct InfoBoxView: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color.lightBlueBox
                Text(title)
                    .font(.system(size: TweetCounterConstants.infoTitleFontSize, weight: .medium))
                    .foregroundColor(.black)
            }
            .frame(height: TweetCounterConstants.infoBoxHeaderHeight)
            
            ZStack {
                Color.white
                Text(value)
                    .font(.system(size: TweetCounterConstants.infoValueFontSize, weight: .medium))
                    .foregroundColor(.black)
            }
            .frame(maxHeight: .infinity)
        }
        .frame(width: TweetCounterConstants.infoBoxWidth, height: TweetCounterConstants.infoBoxHeight)
        .background(Color.lightBlueBox)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.lightBlueBox, lineWidth: 2)
        )
        .cornerRadius(8)
    }
}
