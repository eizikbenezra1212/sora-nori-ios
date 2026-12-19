import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: StoreManager
    @State private var selectedGender: GenderFilter = .all
    let onSelectProduct: (Product) -> Void

    private var totalForSelectedGender: Int {
        CatalogData.products.filter { $0.gender.matches(selectedGender) }.count
    }

    private var viewAllButtonTitle: String {
        switch selectedGender {
        case .women:
            return "לכל \(totalForSelectedGender) פריטי הנשים בקטלוג"
        case .men:
            return "לכל \(totalForSelectedGender) פריטי הגברים בקטלוג"
        case .all:
            return "לכל \(totalForSelectedGender) הפריטים בקטלוג"
        }
    }

    private var highlightedProducts: [Product] {
        let filtered = CatalogData.products.filter { $0.gender.matches(selectedGender) }
        if selectedGender == .women {
            let showcaseOrder = [
                "women-bodycon-dress",
                "women-cotton-tee-dress",
                "women-crop-zip-hoodie",
                "women-skater-skirt",
                "women-washed-crop-tee",
                "women-graphic-wave"
            ]
            let byId = Dictionary(uniqueKeysWithValues: filtered.map { ($0.id, $0) })
            let prioritized = showcaseOrder.compactMap { byId[$0] }
            if prioritized.count >= 6 {
                return Array(prioritized.prefix(6))
            }
        }
        let featured = filtered.filter { $0.isFeatured }
        var list = featured.isEmpty ? filtered : featured
        if selectedGender == .men {
            list = list.filter { $0.gender == .men } + list.filter { $0.gender != .men }
        }
        return Array(list.prefix(6))
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    editorialHeader
                    trustStrip
                    collectionsCarousel
                    genderQuickFilter
                    curatedSection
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
        VStack(alignment: .center, spacing: 6) {
            Text("ZQ")
                .font(.system(size: 28, weight: .regular, design: .serif))
                .tracking(4.5)
                .foregroundStyle(EditorialTheme.charcoal)
                .frame(maxWidth: .infinity)

            Text("אופנת רחוב ומינימליזם · גברים ונשים")
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)
        }
        .padding(.vertical, 8)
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
    }

    private func trustBadge(icon: String, title: String, subtitle: String) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(EditorialTheme.sand)
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(EditorialTheme.charcoal)
            Text(subtitle)
                .font(.system(size: 10))
                .foregroundStyle(EditorialTheme.taupe)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
        }
        .frame(maxWidth: .infinity)
    }

    private var collectionsCarousel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("שלוש קולקציות, בית אופנה אחד")
                .font(EditorialTheme.editorialTitle(20))
                .foregroundStyle(EditorialTheme.charcoal)

            HStack(spacing: 12) {
                collectionCard(for: .street)
                collectionCard(for: .minimal)
            }
            graphicEditionBanner
        }
    }

    private var graphicEditionBanner: some View {
        Button {
            store.openCatalog(collection: .graphic, gender: .all)
        } label: {
            HStack(spacing: 0) {
                EditorialTheme.stoneSurface
                    .frame(width: 118, height: 124)
                    .overlay {
                        Image(BrandCollection.graphic.heroImageName)
                            .resizable()
                            .scaledToFill()
                    }
                    .clipped()

                VStack(alignment: .leading, spacing: 4) {
                    Text("ZQ Graphic Edition")
                        .font(.system(size: 17, weight: .medium, design: .serif))
                        .tracking(1.5)
                        .foregroundStyle(EditorialTheme.charcoal)
                    Text(BrandCollection.graphic.hebrewSubtitle)
                        .font(.system(size: 12))
                        .foregroundStyle(EditorialTheme.taupe)
                        .lineLimit(1)
                    HStack(spacing: 4) {
                        Text("לקולקציה")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(EditorialTheme.charcoal)
                        Image(systemName: "chevron.left")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(EditorialTheme.sand)
                    }
                    .padding(.top, 2)
                }
                .padding(12)
                Spacer(minLength: 0)
            }
            .editorialCard(cornerRadius: 16)
        }
        .buttonStyle(.plain)
    }

    private func collectionCard(for collection: BrandCollection) -> some View {
        Button {
            store.openCatalog(collection: collection, gender: selectedGender)
        } label: {
            VStack(alignment: .leading, spacing: 0) {
                EditorialTheme.stoneSurface
                    .frame(maxWidth: .infinity)
                    .frame(height: 118)
                    .overlay {
                        Image(collection.heroImageName)
                            .resizable()
                            .scaledToFill()
                    }
                    .clipped()

                VStack(alignment: .leading, spacing: 4) {
                    Text(collection.title)
                        .font(.system(size: 17, weight: .medium, design: .serif))
                        .tracking(2)
                        .foregroundStyle(EditorialTheme.charcoal)
                    Text(collection.hebrewSubtitle)
                        .font(.system(size: 12))
                        .foregroundStyle(EditorialTheme.taupe)
                        .lineLimit(1)
                    HStack(spacing: 4) {
                        Text("לקולקציה")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(EditorialTheme.charcoal)
                        Image(systemName: "chevron.left")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(EditorialTheme.sand)
                    }
                    .padding(.top, 4)
                }
                .padding(12)
            }
            .editorialCard(cornerRadius: 16)
        }
        .buttonStyle(.plain)
    }

    private var genderQuickFilter: some View {
        HStack(spacing: 10) {
            ForEach(GenderFilter.allCases) { gender in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedGender = gender
                    }
                } label: {
                    Text(gender.title)
                        .font(.system(size: 14, weight: selectedGender == gender ? .semibold : .regular))
                        .lineLimit(1)
                        .foregroundStyle(selectedGender == gender ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            Capsule()
                                .fill(selectedGender == gender ? EditorialTheme.charcoal : EditorialTheme.stoneSurface)
                        )
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var curatedSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("נבחרים מהקולקציות")
                    .font(EditorialTheme.editorialTitle(20))
                    .foregroundStyle(EditorialTheme.charcoal)
                Spacer()
                Button("לכל הקטלוג") {
                    store.openCatalog(collection: nil, gender: selectedGender)
                }
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(EditorialTheme.sand)
            }

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)], spacing: 18) {
                ForEach(highlightedProducts) { product in
                    ProductCardView(product: product) {
                        onSelectProduct(product)
                    }
                }
            }

            Button {
                store.openCatalog(collection: nil, gender: selectedGender)
            } label: {
                HStack(spacing: 6) {
                    Text(viewAllButtonTitle)
                        .font(.system(size: 14, weight: .semibold))
                    Image(systemName: "chevron.left")
                        .font(.system(size: 12, weight: .semibold))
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
        }
    }
}
