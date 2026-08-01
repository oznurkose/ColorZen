//
//  ContentView.swift
//  ColorZen
//
//  Created by Öznur Köse on 1.08.2026.
//

import SwiftUI

struct ContentView: View {
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(ColorFamily.all) { family in
                        NavigationLink(value: family) {
                            ColorFamilyTile(family: family)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Color Zen")
            .navigationDestination(for: ColorFamily.self) { family in
                ShadesView(family: family)
            }
        }
    }
}

private struct ColorFamilyTile: View {
    let family: ColorFamily

    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(
                LinearGradient(
                    colors: family.shades.map { Color(hex: $0) },
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(height: 140)
            .overlay(alignment: .bottomLeading) {
                Text(family.name)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(12)
            }
    }
}

#Preview {
    ContentView()
}
