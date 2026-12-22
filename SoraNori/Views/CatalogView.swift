import SwiftUI

struct CatalogView: View {
    @EnvironmentObject private var store: StoreManager
    @State private var searchText: String = ""
    @State private var selectedCategory: GarmentCategory? = nil
    @State private var sortOption: CatalogSort = .featured
    let onSelectProduct: (Product) -> Void

    private var gender: GenderFilter {
        store.catalogGenderFilter == .women ? .women : .men
    }

    private var genderTitle: String { gender == .women ? "נשים" : "גברים" }

    /// Strict: only the selected gender AND the selected season
    private var genderMatchedProducts: [Product] {
        var list = CatalogData.products.filter { $0.gender.matches(gender) && $0.season == store.catalogSeasonFilter }
        if store.catalogSaleOnly {
            list = list.filter { $0.isOnWinterSale }
        }
        return list
    }

    /// Collections that actually have items in the current gender + season
    private var availableCollections: [BrandCollection] {
        let present = Set(genderMatchedProducts.map(\.collection))
        return BrandCollection.allCases.filter { present.contains($0) }
    }

    private var baseFilteredProducts: [Product] {
        var list = genderMatchedProducts
        if let col = store.catalogCollectionFilter {
            list = list.filter { $0.collection == col }
        }
        return list
    }

    private var availableCategories: [GarmentCategory] {
        let present = Set(baseFilteredProducts.map(\.category))
        return GarmentCategory.allCases.filter { present.contains($0) }
    }

    private var filteredProducts: [Product] {
        var list = baseFilteredProducts

        if let cat = selectedCategory {
            list = list.filter { $0.category == cat }
        }

        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if !query.isEmpty {
            list = list.filter {
                $0.hebrewTitle.lowercased().contains(query) ||
                $0.englishName.lowercased().contains(query) ||
                $0.collection.title.lowercased().contains(query) ||
                $0.category.title.lowercased().contains(query)
            }
        }

        switch sortOption {
        case .featured:
            return list
        case .priceLowToHigh:
            return list.sorted { $0.priceNIS < $1.priceNIS }
        case .priceHighToLow:
            return list.sorted { $0.priceNIS > $1.priceNIS }
        }
    }

    private var showAllButtonTitle: String {
        let totalForGender = genderMatchedProducts.count
        _ = totalForGender
        return "הצג את כל פריטי \(genderTitle) · \(store.catalogSeasonFilter.title)"
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 14) {
                    GenderSelectorView()
                    SeasonSelectorView()
                    if store.catalogSeasonFilter == .winter {
                        winterSaleBanner
                    }
                    searchBar
                    collectionFilters
                    activeCollectionBanner
                    categoryChips
                    sortAndCountBar

                    if filteredProducts.isEmpty {
                        emptyState
                    } else {
                        LazyVGrid(
                            columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)],
                            spacing: 18
                        ) {
                            ForEach(filteredProducts) { product in
                                ProductCardView(product: product) {
                                    onSelectProduct(product)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 28)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("קטלוג \(genderTitle) · \(store.catalogSeasonFilter.title)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    AccessibilityHeaderButton()
                }
            }
            .onAppear {
                if let c = store.screenshotCategory { selectedCategory = c }
            }
            .onChange(of: store.catalogCollectionFilter) { _, _ in
                if let cat = selectedCategory, !availableCategories.contains(cat) {
                    selectedCategory = nil
                }
            }
            .onChange(of: store.catalogGenderFilter) { _, _ in
                resetDependentFilters()
            }
            .onChange(of: store.catalogSeasonFilter) { _, _ in
                resetDependentFilters()
            }
        }
    }

    private var searchBar: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .zqSecondaryText()
            TextField("חיפוש ב\(genderTitle) · \(store.catalogSeasonFilter.title)...", text: $searchText)
                .accessibilityLabel("חיפוש בקטלוג \(genderTitle) \(store.catalogSeasonFilter.title)")
                .zqFont(size: 14)
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .zqSecondaryText()
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .editorialCard(cornerRadius: 12)
    }

    /// Understated winter sale strip — black / warm-stone luxury styling; tap to show only sale items
    private var winterSaleBanner: some View {
        Button {
            store.catalogSaleOnly.toggle()
        } label: {
            HStack(spacing: 10) {
                Rectangle()
                    .fill(EditorialTheme.sand)
                    .frame(width: 22, height: 1)
                Text(store.catalogSaleOnly ? "מבצע חורף · \(genderTitle) · מוצג" : "מבצע חורף · \(genderTitle)")
                    .zqFont(size: 15, weight: .medium, design: .serif)
                    .tracking(2.2)
                    .foregroundStyle(EditorialTheme.alabaster)
                Rectangle()
                    .fill(EditorialTheme.sand)
                    .frame(width: 22, height: 1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 11)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(EditorialTheme.charcoal)
            )
            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("מבצע חורף \(genderTitle)")
        .accessibilityHint(store.catalogSaleOnly ? "מציג שוב את כל פריטי החורף" : "מציג רק את פריטי מבצע החורף של \(genderTitle)")
        .accessibilityAddTraits(store.catalogSaleOnly ? [.isSelected, .isButton] : .isButton)
    }

    private func resetDependentFilters() {
        if let col = store.catalogCollectionFilter, !availableCollections.contains(col) {
            store.catalogCollectionFilter = nil
        }
        if let cat = selectedCategory, !availableCategories.contains(cat) {
            selectedCategory = nil
        }
        if store.catalogSeasonFilter == .summer {
            store.catalogSaleOnly = false
        }
    }

    private var collectionFilters: some View {
        VStack(alignment: .leading, spacing: 10) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    collectionPill(title: "כל הקולקציות", active: store.catalogCollectionFilter == nil) {
                        store.catalogCollectionFilter = nil
                        selectedCategory = nil
                        searchText = ""
                    }
                    ForEach(availableCollections) { col in
                        collectionPill(title: col.title, active: store.catalogCollectionFilter == col) {
                            store.catalogCollectionFilter = col
                        }
                    }
                }
                .padding(.vertical, 1)
            }
        }
    }

    private func genderPill(title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .zqFont(size: 14, weight: active ? .semibold : .regular)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .foregroundStyle(active ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(active ? EditorialTheme.charcoal : EditorialTheme.stoneSurface)
                )
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private func collectionPill(title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .zqFont(size: 13, weight: active ? .semibold : .regular)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .foregroundStyle(active ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .background(
                    Capsule()
                        .fill(active ? EditorialTheme.sand : EditorialTheme.stoneSurface)
                )
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var activeCollectionBanner: some View {
        if let col = store.catalogCollectionFilter, genderMatchedProducts.count > baseFilteredProducts.count {
            HStack(spacing: 10) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("מוצגת קולקציית \(col.title) בלבד")
                        .zqFont(size: 12, weight: .semibold)
                        .foregroundStyle(EditorialTheme.charcoal)
                    Text("מציג \(baseFilteredProducts.count) מתוך \(genderMatchedProducts.count) פריטים")
                        .zqFont(size: 11)
                        .zqSecondaryText()
                }
                Spacer(minLength: 6)
                Button {
                    store.catalogCollectionFilter = nil
                    selectedCategory = nil
                } label: {
                    Text(showAllButtonTitle)
                        .zqFont(size: 12, weight: .semibold)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .foregroundStyle(EditorialTheme.alabaster)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Capsule().fill(EditorialTheme.charcoal))
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .editorialCard(cornerRadius: 12)
        }
    }

    @ViewBuilder
    private var categoryChips: some View {
        if availableCategories.count > 1 {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    chip(title: "כל הדגמים", active: selectedCategory == nil) {
                        selectedCategory = nil
                    }
                    ForEach(availableCategories) { category in
                        chip(title: category.title, active: selectedCategory == category) {
                            selectedCategory = category
                        }
                    }
                }
            }
        }
    }

    private func chip(title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .zqFont(size: 13, weight: active ? .semibold : .regular)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .foregroundStyle(active ? EditorialTheme.charcoal : EditorialTheme.taupe)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(active ? EditorialTheme.cardWhite : Color.clear)
                )
                .overlay(
                    Capsule()
                        .stroke(active ? EditorialTheme.charcoal : EditorialTheme.hairline, lineWidth: 1)
                )
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private var sortAndCountBar: some View {
        HStack {
            Text("\(filteredProducts.count) פריטים · \(genderTitle) · \(store.catalogSeasonFilter.title)")
                .zqFont(size: 13)
                .zqSecondaryText()
            Spacer()
            Menu {
                ForEach(CatalogSort.allCases) { option in
                    Button {
                        sortOption = option
                    } label: {
                        if option == sortOption {
                            Label(option.title, systemImage: "checkmark")
                        } else {
                            Text(option.title)
                        }
                    }
                }
            } label: {
                HStack(spacing: 5) {
                    Image(systemName: "arrow.up.arrow.down")
                        .zqFont(size: 11)
                    Text(sortOption.title)
                        .zqFont(size: 13, weight: .medium)
                }
                .foregroundStyle(EditorialTheme.charcoal)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Capsule().fill(EditorialTheme.stoneSurface))
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .zqFont(size: 28)
                .zqSecondaryText()
            Text("לא נמצאו פריטים תואמים")
                .zqFont(size: 16, weight: .medium)
                .foregroundStyle(EditorialTheme.charcoal)
            Button("איפוס סינונים") {
                searchText = ""
                store.catalogCollectionFilter = nil
                store.catalogSaleOnly = false
                selectedCategory = nil
            }
            .zqFont(size: 14, weight: .semibold)
            .zqSecondaryText(EditorialTheme.sand)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 48)
    }
}
