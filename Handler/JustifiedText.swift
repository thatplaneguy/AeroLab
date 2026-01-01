//
//  JustifiedText.swift
//  AeroLab
//
//

//found online

import SwiftUI

struct JustifiedText: UIViewRepresentable {
    private let text: String
    private let font: UIFont

    init(_ text: String, font: UIFont = .systemFont(ofSize: 18)) {
        self.text = text
        self.font = font
    }

    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.font = font
        textView.textAlignment = .justified
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = 0
        return textView
    }

    func updateUIView(_ uiView: UITextView, context: Context) {
        uiView.text = text
    }
}
