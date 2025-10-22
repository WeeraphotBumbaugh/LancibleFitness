//
//  GlanceView.swift
//  LancibleFitness
//
//  Created by Weeraphot Bumbaugh on 10/18/25.
//
import SwiftUI
import WatchKit

struct GlanceView: View {
    @StateObject var vm: GlanceVM

    @State private var autoRefresh = true
    private let timer = Timer.publish(every: 10, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack {
            HStack {
                StepsTile(vm: vm)
                TimeTile()
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)

            Spacer(minLength: 8)

            HeartTile(vm: vm)
        }
        .navigationTitle("")
        .toolbar(.hidden, for: .navigationBar)
        .onAppear { vm.refreshMock() }
        .onReceive(timer) { _ in
            guard autoRefresh else { return }
            vm.refreshMock()
        }
    }
}

// MARK: - Tiles

private struct StepsTile: View {
    @ObservedObject var vm: GlanceVM
    var body: some View {
        NavigationLink {
            StepsDetailView(vm: vm)
        } label: {
            HStack(spacing: 6) {
                Text("\(vm.snapshot.steps)")
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .allowsTightening(true)
                    .layoutPriority(1)
                Image(systemName: "figure.run")
                    .accessibilityHidden(true)
            }
            .font(.title3.weight(.bold))
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .frame(minHeight: 44)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Steps")
            .accessibilityValue("\(vm.snapshot.steps)")
            .accessibilityHint("Opens steps")
            .accessibilityAddTraits(.isButton)
            .accessibilitySortPriority(2)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(TapGesture().onEnded { Haptics.tap() })
    }
}

private struct TimeTile: View {
    var body: some View {
        Text(Date.now, style: .time)
            .font(.headline.weight(.semibold))
            .lineLimit(1)
            .minimumScaleFactor(0.7)
            .allowsTightening(true)
            .layoutPriority(2)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .foregroundStyle(.primary)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Time")
            .accessibilityHint("Current time")
            .accessibilitySortPriority(3)
    }
}

private struct HeartTile: View {
    @ObservedObject var vm: GlanceVM
    var body: some View {
        NavigationLink {
            HeartDetailView(vm: vm)
        } label: {
            VStack(spacing: 8) {
                Text("\(vm.snapshot.heartBPM) BPM")
                    .font(.title2.weight(.heavy))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .allowsTightening(true)

                HeartBeatIcon()
                    .scaledToFit()
                    .frame(height: 56)
                    .frame(maxHeight: 56)
                    .accessibilityHidden(true)
            }
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
            .frame(minHeight: 60)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Heart rate")
            .accessibilityValue("\(vm.snapshot.heartBPM) beats per minute")
            .accessibilityHint("Opens heart rate")
            .accessibilityAddTraits(.isButton)
            .accessibilitySortPriority(1)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(TapGesture().onEnded { Haptics.tap() })
    }
}

private struct HeartBeatIcon: View {
    var body: some View {
        ZStack {
            Image(systemName: "heart.fill")
                .resizable()
                .scaledToFit()
                .accessibilityHidden(true)
            Image(systemName: "waveform.path.ecg")
                .resizable()
                .scaledToFit()
                .padding(10)
                .foregroundStyle(.white)
                .accessibilityHidden(true)
        }
        .foregroundStyle(.red)
    }
}

#Preview {
    NavigationStack {
        GlanceView(vm: GlanceVM())
    }
}

enum Haptics {
    static func tap() { WKInterfaceDevice.current().play(.click) }
    static func select() { WKInterfaceDevice.current().play(.click) }
}


#Preview {
    GlanceView(vm: GlanceVM())
}
