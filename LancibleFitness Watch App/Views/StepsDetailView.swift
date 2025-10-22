//
//  StepsDetailView.swift
//  LancibleFitness
//
//  Created by Weeraphot Bumbaugh on 10/21/25.
//
import SwiftUI

struct StepsDetailView: View {
    @ObservedObject var vm: GlanceVM

    var body: some View {
        VStack(spacing: 12) {
            Text("\(vm.snapshot.steps)")
                .font(.system(size: 56, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .minimumScaleFactor(0.8)

            Text("Today’s steps")
                .font(.headline)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black.opacity(0.001))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Steps today")
        .accessibilityValue("\(vm.snapshot.steps)")
        .task { Haptics.select() } 
    }
}

#Preview {
    NavigationStack {
        StepsDetailView(vm: GlanceVM())
    }
}
