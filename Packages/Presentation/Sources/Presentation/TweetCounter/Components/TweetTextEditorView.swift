//
//  TweetTextEditorView.swift
//  Presentation
//
//  Created by Al-attar on 05/09/2025.
//

import SwiftUI

// MARK: - Text Editor
struct TweetTextEditorView: View {
    @Binding var text: String
    
    var body: some View {
        TextEditor(text: $text)
            .padding(8)
            .background(Color.white)
            .cornerRadius(TweetCounterConstants.editorCornerRadius)
            .interactiveDismissDisabled()
            .overlay(
                RoundedRectangle(cornerRadius: TweetCounterConstants.editorCornerRadius)
                    .stroke(Color.gray.opacity(0.5), lineWidth: TweetCounterConstants.borderLineWidth)
            )
            .frame(width: TweetCounterConstants.textEditorWidth, height: TweetCounterConstants.textEditorHeight)
    }
}
