//
//  HeartDetailView.swift
//  LancibleFitness
//
//  Created by Weeraphot Bumbaugh on 10/21/25.
//
import SwiftUI

struct HeartDetailView: View {
    @ObservedObject var vm: GlanceVM

    var body: some View {
        VStack(spacing: 12) {
            Text("\(vm.snapshot.heartBPM)")
                .font(.system(size: 56, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .minimumScaleFactor(0.8)

            Text("Current BPM")
                .font(.headline)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black.opacity(0.001))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Heart rate")
        .accessibilityValue("\(vm.snapshot.heartBPM) beats per minute")
        .task { Haptics.select() } 
    }
}

#Preview {
    NavigationStack {
        HeartDetailView(vm: GlanceVM())
    }
}
