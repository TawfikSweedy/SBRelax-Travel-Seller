/// An option from a fixed list, stored by [id] and shown in the app language.
class CatalogItem {
  const CatalogItem(this.id, this.en, this.ar);

  final String id;
  final String en;
  final String ar;

  String label(String languageCode) => languageCode == 'ar' ? ar : en;

  static CatalogItem? byId(List<CatalogItem> items, String? id) {
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
