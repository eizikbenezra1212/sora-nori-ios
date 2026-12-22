import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: StoreManager
    @Environment(\.zqHighContrast) private var highContrast
    let onSelectProduct: (Product) -> Void

    private var gender: GenderFilter {
        store.catalogGenderFilter == .women ? .women : .men
    }

    private var genderTitle: String { gender == .women ? "נשים" : "גברים" }

    /// Only the selected gender AND the selected season
    private var sectionProducts: [Product] {
        CatalogData.products.filter { $0.gender.matches(gender) && $0.season == store.catalogSeasonFilter }
    }

    private var highlightedProducts: [Product] {
        var list = sectionProducts
        if gender == .women && store.catalogSeasonFilter == .summer {
            let showcaseOrder = [
                "women-bodycon-dress",
                "women-cotton-tee-dress",
                "women-summer-tee-dress-stone",
                "women-skater-skirt",
                "women-washed-crop-tee",
                "women-crop-top"
            ]
            let byId = Dictionary(uniqueKeysWithValues: list.map { ($0.id, $0) })
            let prioritized = showcaseOrder.compactMap { byId[$0] }
            let rest = list.filter { !showcaseOrder.contains($0.id) }
            list = prioritized + rest
        } else {
            let featured = list.filter { $0.isFeatured }
            if !featured.isEmpty {
                list = featured + list.filter { !$0.isFeatured }
            }
        }
        return Array(list.prefix(6))
    }

    private var saleCount: Int {
        CatalogData.products.filter { $0.gender.matches(gender) && $0.season == .winter && $0.isOnWinterSale }.count
    }

    private var viewAllButtonTitle: String {
        "לכל \(sectionProducts.count) פריטי \(store.catalogSeasonFilter.title) של \(genderTitle)"
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    editorialHeader
                    GenderSelectorView()
                    SeasonSelectorView()
                    if store.catalogSeasonFilter == .winter && saleCount > 0 {
                        winterSaleBanner
                    }
                    curatedSection
                    trustStrip
                    collectionsCarousel
                    InfoLinksSection()
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 28)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var editorialHeader: some View {
        ZStack {
            VStack(alignment: .center, spacing: 6) {
                Text("ZQ")
                    .zqFont(size: 28, weight: .regular, design: .serif)
                    .tracking(4.5)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)

                Text("אופנת רחוב ומינימליזם")
                    .zqFont(size: 13)
                    .zqSecondaryText()
            }
            .frame(maxWidth: .infinity)

            HStack {
                Spacer()
                AccessibilityHeaderButton()
            }
        }
        .padding(.vertical, 8)
    }

    private var winterSaleBanner: some View {
        Button {
            store.openCatalog(gender: gender, season: .winter, saleOnly: true)
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "tag")
                    .zqFont(size: 15, weight: .semibold)
                Text("מבצע חורף · \(genderTitle)")
                    .zqFont(size: 15, weight: .medium, design: .serif)
                    .tracking(1.5)
                Spacer()
                Text("\(saleCount) פריטים")
                    .zqFont(size: 13)
                Image(systemName: "chevron.left")
                    .zqFont(size: 12, weight: .semibold)
            }
            .foregroundStyle(EditorialTheme.alabaster)
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(EditorialTheme.charcoal)
            )
            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("מבצע חורף \(genderTitle), \(saleCount) פריטים")
        .accessibilityHint("פותח את פריטי מבצע החורף של \(genderTitle)")
    }

    private var trustStrip: some View {
        HStack(spacing: 10) {
            trustBadge(icon: "checkmark.shield", title: "פטור ממכס", subtitle: "כל הפריטים עד ₪249")
            Divider().frame(height: 28)
            trustBadge(icon: "shippingbox", title: "משלוח לישראל", subtitle: "זמן אספקה עד 15 ימים")
            Divider().frame(height: 28)
            trustBadge(icon: "ruler", title: "מידות בס״מ", subtitle: "טבלה מדויקת")
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 10)
        .editorialCard(cornerRadius: 14)
        .accessibilityElement(children: .combine)
    }

    private func trustBadge(icon: String, title: String, subtitle: String) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon)
                .zqFont(size: 14, weight: .medium)
                .zqSecondaryText(EditorialTheme.sand)
                .accessibilityHidden(true)
            Text(title)
                .zqFont(size: 12, weight: .semibold)
                .foregroundStyle(EditorialTheme.charcoal)
            Text(subtitle)
                .zqFont(size: 10)
                .zqSecondaryText()
                .lineLimit(2)
                .minimumScaleFactor(0.85)
        }
        .frame(maxWidth: .infinity)
    }

    /// Collections that have items in the current gender + season
    private var availableCollections: [BrandCollection] {
        BrandCollection.allCases.filter { col in sectionProducts.contains { $0.collection == col } }
    }

    @ViewBuilder
    private var collectionsCarousel: some View {
        if !availableCollections.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Text("קולקציות \(store.catalogSeasonFilter.title) · \(genderTitle)")
                    .zqEditorialTitle(20)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)

                ForEach(availableCollections) { col in
                    collectionBanner(for: col)
                }
            }
        }
    }

    private func collectionImage(for collection: BrandCollection) -> String {
        if collection == .graphic { return BrandCollection.graphic.heroImageName }
        if let p = sectionProducts.first(where: { $0.collection == collection }) {
            return p.cardImageName
        }
        return collection.heroImageName
    }

    private func collectionBanner(for collection: BrandCollection) -> some View {
        let count = sectionProducts.filter { $0.collection == collection }.count
        return Button {
            store.openCatalog(collection: collection, gender: gender, season: store.catalogSeasonFilter)
        } label: {
            HStack(spacing: 0) {
                EditorialTheme.stoneSurface
                    .frame(width: 118, height: 124)
                    .overlay {
                        Image(collectionImage(for: collection))
                            .resizable()
                            .scaledToFill()
                    }
                    .clipped()
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    Text(collection.title)
                        .zqFont(size: 17, weight: .medium, design: .serif)
                        .tracking(1.5)
                        .foregroundStyle(EditorialTheme.charcoal)
                    Text("\(genderTitle) · \(store.catalogSeasonFilter.title) · \(count) פריטים")
                        .zqFont(size: 12)
                        .zqSecondaryText()
                        .lineLimit(1)
                    HStack(spacing: 4) {
                        Text("לקולקציה")
                            .zqFont(size: 12, weight: .semibold)
                            .foregroundStyle(EditorialTheme.charcoal)
                        Image(systemName: "chevron.left")
                            .zqFont(size: 10, weight: .semibold)
                            .zqSecondaryText(EditorialTheme.sand)
                    }
                    .padding(.top, 2)
                }
                .padding(12)
                Spacer(minLength: 0)
            }
            .editorialCard(cornerRadius: 16)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(collection.title), \(genderTitle), \(store.catalogSeasonFilter.title), \(count) פריטים")
        .accessibilityHint("פותח את הקולקציה בקטלוג")
    }

    private var curatedSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("נבחרים · \(genderTitle) \(store.catalogSeasonFilter.title)")
                    .zqEditorialTitle(20)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                Button("לכל הקטלוג") {
                    store.openCatalog(collection: nil, gender: gender, season: store.catalogSeasonFilter)
                }
                .zqFont(size: 13, weight: .medium)
                .zqSecondaryText(highContrast ? EditorialTheme.charcoal : EditorialTheme.sand)
                .accessibilityHint("פותח את הקטלוג של \(genderTitle) \(store.catalogSeasonFilter.title)")
            }

            if highlightedProducts.isEmpty {
                Text("אין כרגע פריטים במחלקה זו")
                    .zqFont(size: 14)
                    .zqSecondaryText()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
            } else {
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)], spacing: 18) {
                    ForEach(highlightedProducts) { product in
                        ProductCardView(product: product) {
                            onSelectProduct(product)
                        }
                    }
                }
            }

            Button {
                store.openCatalog(collection: nil, gender: gender, season: store.catalogSeasonFilter)
            } label: {
                HStack(spacing: 6) {
                    Text(viewAllButtonTitle)
                        .zqFont(size: 14, weight: .semibold)
                    Image(systemName: "chevron.left")
                        .zqFont(size: 12, weight: .semibold)
                }
                .foregroundStyle(EditorialTheme.alabaster)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(
                    Capsule()
                        .fill(EditorialTheme.charcoal)
                )
                .contentShape(Capsule())
            }
            .buttonStyle(.plain)
            .padding(.top, 4)
            .accessibilityLabel(viewAllButtonTitle)
        }
    }
}
