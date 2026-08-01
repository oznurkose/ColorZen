//
//  ShadesView.swift
//  ColorZen
//

import SwiftUI
import AudioToolbox

/// Tap-to-swap sort: shades load shuffled, and matching `family.shades` (lightest to darkest) wins.
struct ShadesView: View {
    let family: ColorFamily

    @State private var currentShades: [String] = []
    @State private var selectedIndex: Int?
    @State private var isSolved = false

    var body: some View {
        VStack(spacing: 12) {
            ForEach(Array(currentShades.enumerated()), id: \.offset) { index, hex in
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(hex: hex))
                    .frame(maxWidth: .infinity)
                    .frame(height: 64)
                    .overlay {
                        if selectedIndex == index {
                            RoundedRectangle(cornerRadius: 16)
                                .strokeBorder(.white, lineWidth: 4)
                        }
                    }
                    .onTapGesture { select(index) }
            }
        }
        .padding()
        .navigationTitle(family.name)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: shuffle)
        .overlay {
            if isSolved {
                SuccessOverlay(familyName: family.name, onPlayAgain: shuffle)
            }
        }
    }

    private func shuffle() {
        var shuffled = family.shades
        repeat {
            shuffled.shuffle()
        } while shuffled == family.shades

        currentShades = shuffled
        selectedIndex = nil
        isSolved = false
    }

    private func select(_ index: Int) {
        guard !isSolved else { return }

        UIImpactFeedbackGenerator(style: .light).impactOccurred()

        if let selected = selectedIndex, selected != index {
            withAnimation(.spring(duration: 0.3)) {
                currentShades.swapAt(selected, index)
            }
            selectedIndex = nil
            checkForWin()
        } else {
            selectedIndex = selectedIndex == index ? nil : index
        }
    }

    private func checkForWin() {
        guard currentShades == family.shades else { return }
        isSolved = true
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        AudioServicesPlaySystemSound(1025)
    }
}

private struct SuccessOverlay: View {
    let familyName: String
    let onPlayAgain: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.35).ignoresSafeArea()
            VStack(spacing: 16) {
                Text("Nice.")
                    .font(.largeTitle.bold())
                Text("\(familyName) sorted.")
                    .foregroundStyle(.secondary)
                Button("Play Again", action: onPlayAgain)
                    .buttonStyle(.borderedProminent)
            }
            .padding(32)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 24))
            .padding(40)
        }
        .transition(.opacity)
    }
}

#Preview {
    NavigationStack {
        ShadesView(family: ColorFamily.all[0])
    }
}
