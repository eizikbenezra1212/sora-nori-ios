import SwiftUI

/// Prominent Men / Women selector. Exactly one gender is selected at all times.
struct GenderSelectorView: View {
    @EnvironmentObject private var store: StoreManager
    @Environment(\.zqHighContrast) private var highContrast

    var body: some View {
        HStack(spacing: 10) {
            genderButton(.men, title: "גברים", icon: "figure.stand")
            genderButton(.women, title: "נשים", icon: "figure.stand.dress")
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("בחירת מחלקה: גברים או נשים")
    }

    private func genderButton(_ gender: GenderFilter, title: String, icon: String) -> some View {
        let active = store.catalogGenderFilter == gender || (gender == .men && store.catalogGenderFilter == .all)
        return Button {
            if store.zqReduceMotionForActions {
                store.catalogGenderFilter = gender
            } else {
                withAnimation(.easeInOut(duration: 0.2)) { store.catalogGenderFilter = gender }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .zqFont(size: 18, weight: .semibold)
                Text(title)
                    .zqFont(size: 18, weight: .bold)
            }
            .foregroundStyle(active ? EditorialTheme.alabaster : EditorialTheme.charcoal)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(active ? EditorialTheme.charcoal : EditorialTheme.stoneSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(active ? EditorialTheme.charcoal : EditorialTheme.border(highContrast), lineWidth: highContrast ? 1.5 : 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("מחלקת \(title)")
        .accessibilityHint("מציג רק בגדי \(title)")
        .accessibilityAddTraits(active ? [.isSelected, .isButton] : .isButton)
    }
}

/// Prominent Summer / Winter tabs inside the selected gender section.
struct SeasonSelectorView: View {
    @EnvironmentObject private var store: StoreManager
    @Environment(\.zqHighContrast) private var highContrast

    private var genderTitle: String {
        store.catalogGenderFilter == .women ? "נשים" : "גברים"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 0) {
                seasonButton(.summer)
                seasonButton(.winter)
            }
            .padding(4)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(EditorialTheme.stoneSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(EditorialTheme.border(highContrast), lineWidth: highContrast ? 1.5 : 1)
            )

            Text("\(genderTitle) · קולקציית \(store.catalogSeasonFilter.title)")
                .zqFont(size: 13, weight: .semibold)
                .zqSecondaryText()
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("בחירת עונה: קיץ או חורף")
    }

    private func seasonButton(_ season: GarmentSeason) -> some View {
        let active = store.catalogSeasonFilter == season
        return Button {
            if store.zqReduceMotionForActions {
                store.catalogSeasonFilter = season
            } else {
                withAnimation(.easeInOut(duration: 0.2)) { store.catalogSeasonFilter = season }
            }
        } label: {
            HStack(spacing: 7) {
                Image(systemName: season.icon)
                    .zqFont(size: 16, weight: .semibold)
                Text(season.title)
                    .zqFont(size: 17, weight: .bold)
            }
            .foregroundStyle(active ? EditorialTheme.alabaster : EditorialTheme.charcoal)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 11, style: .continuous)
                    .fill(active ? EditorialTheme.charcoal : Color.clear)
            )
            .contentShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("קולקציית \(season.title) \(genderTitle)")
        .accessibilityHint("מציג רק פריטי \(season.title) של \(genderTitle)")
        .accessibilityAddTraits(active ? [.isSelected, .isButton] : .isButton)
    }
}

/// Header button that opens the accessibility settings
struct AccessibilityHeaderButton: View {
    @EnvironmentObject private var store: StoreManager

    var body: some View {
        Button {
            store.showAccessibilitySheet = true
        } label: {
            HStack(spacing: 5) {
                Image(systemName: "accessibility")
                    .zqFont(size: 16, weight: .semibold)
                Text("נגישות")
                    .zqFont(size: 13, weight: .semibold)
            }
            .foregroundStyle(EditorialTheme.charcoal)
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Capsule().fill(EditorialTheme.stoneSurface))
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("נגישות")
        .accessibilityHint("פותח את הגדרות הנגישות: גודל טקסט, ניגודיות והפחתת תנועה")
    }
}

extension StoreManager {
    /// Reduce-motion preference mirrored from the accessibility settings (set by the app root)
    var zqReduceMotionForActions: Bool { UserDefaults.standard.bool(forKey: AccessibilityKeys.reduceMotion) }
}
