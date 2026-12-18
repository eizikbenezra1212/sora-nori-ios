import SwiftUI

struct CatalogView: View {
    @EnvironmentObject private var store: StoreManager
    @State private var searchText: String = ""
    @State private var selectedCategory: GarmentCategory? = nil
    @State private var sortOption: CatalogSort = .featured
    let onSelectProduct: (Product) -> Void

    private var baseFilteredProducts: [Product] {
        var list = CatalogData.products
        if let col = store.catalogCollectionFilter {
            list = list.filter { $0.collection == col }
        }
        return list.filter { $0.gender.matches(store.catalogGenderFilter) }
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

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 14) {
                    searchBar
                    collectionAndGenderFilters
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
            .navigationTitle("קטלוג")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                if let c = store.screenshotCategory { selectedCategory = c }
            }
            .onChange(of: store.catalogCollectionFilter) { _, _ in
                if let cat = selectedCategory, !availableCategories.contains(cat) {
                    selectedCategory = nil
                }
            }
            .onChange(of: store.catalogGenderFilter) { _, _ in
                if let cat = selectedCategory, !availableCategories.contains(cat) {
                    selectedCategory = nil
                }
            }
        }
    }

    private var searchBar: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(EditorialTheme.taupe)
            TextField("חיפוש חולצה, קפוצ׳ון או קולקציה...", text: $searchText)
                .font(.system(size: 14))
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(EditorialTheme.taupe)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .editorialCard(cornerRadius: 12)
    }

    private var collectionAndGenderFilters: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                filterPill(title: "הכל", active: store.catalogCollectionFilter == nil) {
                    store.catalogCollectionFilter = nil
                }
                ForEach(BrandCollection.allCases) { col in
                    filterPill(title: col.title, active: store.catalogCollectionFilter == col) {
                        store.catalogCollectionFilter = col
                    }
                }
            }

            HStack(spacing: 8) {
                ForEach(GenderFilter.allCases) { gender in
                    filterPill(title: gender.title, active: store.catalogGenderFilter == gender, subtle: true) {
                        store.catalogGenderFilter = gender
                    }
                }
            }
        }
    }

    private func filterPill(title: String, active: Bool, subtle: Bool = false, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: active ? .semibold : .regular))
                .foregroundStyle(active ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(active ? (subtle ? EditorialTheme.sand : EditorialTheme.charcoal) : EditorialTheme.stoneSurface)
                )
        }
        .buttonStyle(.plain)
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
                .font(.system(size: 13, weight: active ? .semibold : .regular))
                .foregroundStyle(active ? EditorialTheme.charcoal : EditorialTheme.taupe)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(
                    Capsule()
                        .fill(active ? EditorialTheme.cardWhite : Color.clear)
                )
                .overlay(
                    Capsule()
                        .stroke(active ? EditorialTheme.charcoal : EditorialTheme.hairline, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private var sortAndCountBar: some View {
        HStack {
            Text("\(filteredProducts.count) פריטים")
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)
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
                        .font(.system(size: 11))
                    Text(sortOption.title)
                        .font(.system(size: 13, weight: .medium))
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
                .font(.system(size: 28))
                .foregroundStyle(EditorialTheme.taupe)
            Text("לא נמצאו פריטים תואמים")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(EditorialTheme.charcoal)
            Button("איפוס סינונים") {
                searchText = ""
                store.catalogCollectionFilter = nil
                store.catalogGenderFilter = .all
                selectedCategory = nil
            }
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(EditorialTheme.sand)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 48)
    }
}
