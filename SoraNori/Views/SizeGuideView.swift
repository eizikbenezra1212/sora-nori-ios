import SwiftUI

struct SizeGuideView: View {
    @Environment(\.dismiss) private var dismiss
    let silhouette: GarmentSilhouette
    let garmentName: String
    @State private var activeSilhouette: GarmentSilhouette
    @State private var highlightedSize: GarmentSize = .m

    init(silhouette: GarmentSilhouette, garmentName: String) {
        self.silhouette = silhouette
        self.garmentName = garmentName
        _activeSilhouette = State(initialValue: silhouette)
    }

    private var rows: [SizeMeasurement] {
        CatalogData.sizeChart(for: activeSilhouette)
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    headerNote
                    silhouettePicker
                    sizeTable
                    howToMeasureCard
                }
                .padding(16)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("מדריך מידות בס״מ")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("סגור") { dismiss() }
                        .foregroundStyle(EditorialTheme.charcoal)
                }
            }
        }
    }

    private var headerNote: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(garmentName)
                .font(EditorialTheme.editorialTitle(20))
                .foregroundStyle(EditorialTheme.charcoal)
            Text(activeSilhouette.fitNote)
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)

            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "info.circle.fill")
                    .foregroundStyle(EditorialTheme.amber)
                    .padding(.top, 2)
                Text("מכיוון שכל פריט מיוצר במיוחד לפי הזמנה, אין החלפות על מידה שגויה. מדדו חולצה אהובה מהארון והשוו בסנטימטרים.")
                    .font(.system(size: 12))
                    .foregroundStyle(EditorialTheme.charcoal)
            }
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 12).fill(EditorialTheme.amberSoft))
            .padding(.top, 4)
        }
    }

    private var silhouettePicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                silhouetteChip(.tee, "טי קלאסית")
                silhouetteChip(.oversize, "אוברסייז")
                silhouetteChip(.cropTop, "קרופ-טופ")
                silhouetteChip(.ribTank, "גופיית ריב")
                silhouetteChip(.croppedSweatshirt, "סווטשירט קרופ")
                silhouetteChip(.croppedHoodie, "קפוצ׳ון קרופ")
                silhouetteChip(.crewneck, "סווטשירט")
                silhouetteChip(.hoodie, "קפוצ׳ון")
                silhouetteChip(.leggings, "טייץ גבוה")
                silhouetteChip(.joggers, "טרנינג נשים")
                silhouetteChip(.sweatpants, "טרנינג כבד")
                silhouetteChip(.cargo, "קרגו")
                silhouetteChip(.chino, "צ׳ינו")
                silhouetteChip(.shorts, "שורט")
                silhouetteChip(.widePants, "מכנסיים רחבים")
                silhouetteChip(.cropZipHoodie, "קפוצ׳ון קרופ עם רוכסן")
                silhouetteChip(.washedCropTee, "קרופ שטוף")
                silhouetteChip(.longSleeve, "שרוול ארוך")
                silhouetteChip(.longlineBra, "גוזיית ספורט")
                silhouetteChip(.windbreaker, "ג׳קט רוח")
                silhouetteChip(.teeDress, "שמלת טי")
                silhouetteChip(.bodyconDress, "שמלת מידי")
                silhouetteChip(.bikerShorts, "בייקר שורט")
                silhouetteChip(.skaterSkirt, "חצאית סקייטר")
            }
        }
    }

    private func silhouetteChip(_ s: GarmentSilhouette, _ title: String) -> some View {
        Button {
            activeSilhouette = s
        } label: {
            Text(title)
                .font(.system(size: 13, weight: activeSilhouette == s ? .semibold : .regular))
                .foregroundStyle(activeSilhouette == s ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    Capsule().fill(activeSilhouette == s ? EditorialTheme.charcoal : EditorialTheme.stoneSurface)
                )
        }
        .buttonStyle(.plain)
    }

    private var sizeTable: some View {
        VStack(spacing: 0) {
            HStack {
                Text("מידה").frame(maxWidth: .infinity, alignment: .leading)
                Text(activeSilhouette.isBottom ? "מותניים (ס״מ)" : "רוחב חזה (ס״מ)").frame(maxWidth: .infinity)
                Text("אורך (ס״מ)").frame(maxWidth: .infinity)
                Text(activeSilhouette.isBottom ? "ירכיים (ס״מ)" : "כתפיים (ס״מ)").frame(maxWidth: .infinity)
            }
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(EditorialTheme.taupe)
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(EditorialTheme.stoneSurface)

            ForEach(rows) { row in
                Button {
                    highlightedSize = row.size
                } label: {
                    HStack {
                        Text(row.size.rawValue)
                            .font(.system(size: 15, weight: .bold))
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text(row.chestCm)
                            .frame(maxWidth: .infinity)
                        Text(row.lengthCm)
                            .frame(maxWidth: .infinity)
                        Text(row.shoulderCm)
                            .frame(maxWidth: .infinity)
                    }
                    .font(.system(size: 14, weight: highlightedSize == row.size ? .semibold : .regular))
                    .foregroundStyle(EditorialTheme.charcoal)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 13)
                    .background(highlightedSize == row.size ? EditorialTheme.sandSoft.opacity(0.65) : EditorialTheme.cardWhite)
                }
                .buttonStyle(.plain)
                Divider()
            }
        }
        .editorialCard(cornerRadius: 16)
    }

    private var howToMeasureCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("איך מודדים נכון?")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(EditorialTheme.charcoal)
            if activeSilhouette.isBottom {
                measureLine("מותניים:", "מדדו היקף סביב החלק הצר ביותר של המותן (בס״מ).")
                measureLine("אורך:", "מדדו מקו המותן ועד קצה המכנס בקרסול.")
                measureLine("ירכיים:", "מדדו היקף סביב החלק המלא ביותר של הירכיים (בס״מ).")
            } else {
                measureLine("רוחב חזה:", "פרשו חולצה על משטח ישר ומדדו מבית שחי לבית שחי (בס״מ).")
                measureLine("אורך:", "מדדו מהנקודה הגבוהה בכתף ליד הצווארון ועד קצה השוליים.")
                measureLine("כתפיים:", "מדדו מתפר כתף אחד לתפר הכתף השני בקו ישר.")
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .editorialCard(cornerRadius: 14)
    }

    private func measureLine(_ label: String, _ desc: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(EditorialTheme.charcoal)
            Text(desc)
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)
        }
    }
}
