#if canImport(UIKit)
import SwiftUI

// The theme the controls draw with; set once near the top of the view tree.
private struct ControlsThemeKey: EnvironmentKey {
    static let defaultValue = ThemeTokens.current
}

extension EnvironmentValues {
    var controlsTheme: ThemeTokens {
        get { self[ControlsThemeKey.self] }
        set { self[ControlsThemeKey.self] = newValue }
    }
}

extension View {
    func controlsTheme(_ theme: ThemeTokens) -> some View { environment(\.controlsTheme, theme).themeFont(.body).foregroundStyle(Color(theme.colour.text.primary)).tint(Color(theme.colour.action.primary)) }

    // Plain buttons everywhere; the bordered style on tvOS, where focus needs a visible shape.
    @ViewBuilder func controlButtonStyle() -> some View {
        #if os(tvOS)
        buttonStyle(.bordered)
        #else
        buttonStyle(.plain)
        #endif
    }
}
#endif
