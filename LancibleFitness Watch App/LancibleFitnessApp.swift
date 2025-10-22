//
//  LancibleFitnessApp.swift
//  LancibleFitness Watch App
//
//  Created by Weeraphot Bumbaugh on 10/18/25.
//

import SwiftUI

@main
struct LancibleFitness_Watch_AppApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                GlanceView(vm: GlanceVM())
            }
        }
    }
}
