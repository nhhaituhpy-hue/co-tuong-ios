import SwiftUI

@main
struct CoTuongApp: App {
    @StateObject private var settings = CTSettingsStore()
    @State private var activeMode: CTGameMode? = nil
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ZStack {
                if let mode = activeMode {
                    CTGameView(mode: mode, settings: settings) {
                        CTSoundManager.shared.stopVoices()
                        withAnimation(.easeInOut(duration: 0.26)) { activeMode = nil }
                    }
                    .id(mode)
                    .transition(.opacity)
                } else {
                    CTMainMenuView(
                        settings: settings,
                        onStartGame: { chosen in
                            withAnimation(.easeInOut(duration: 0.26)) { activeMode = chosen }
                        },
                        onReturnToHub: nil
                    )
                    .transition(.opacity)
                }
            }
            .preferredColorScheme(.dark)
            .onAppear {
                HubFluteBGMPlayer.shared.setSuspendedForOAnQuan(false)
                HubFluteBGMPlayer.shared.setSceneActive(true)
            }
            .onChange(of: scenePhase) { phase in
                let isActive = (phase == .active)
                HubFluteBGMPlayer.shared.setSceneActive(isActive)
                CTSoundManager.shared.handleAppSceneActive(isActive)
            }
        }
    }
}
