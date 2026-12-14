import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/shared/models/catalog_item.dart';

/// Reasons offered when rejecting a request; sent by id.
abstract final class RequestReasons {
  static const String other = 'other';

  static const List<CatalogItem> hotel = <CatalogItem>[
    CatalogItem('no_rooms', 'No rooms available', 'لا توجد غرف متاحة'),
    CatalogItem(
      'dates_unavailable',
      'Dates not available',
      'التواريخ غير متاحة',
    ),
    CatalogItem('price_changed', 'Price changed', 'تغيّر السعر'),
    CatalogItem(other, 'Other', 'سبب آخر'),
  ];

  static const List<CatalogItem> car = <CatalogItem>[
    CatalogItem(
      'car_unavailable',
      'Car not available on these dates',
      'السيارة غير متاحة في هذه التواريخ',
    ),
    CatalogItem(
      'documents_invalid',
      'Documents incomplete or invalid',
      'المستندات ناقصة أو غير صالحة',
    ),
    CatalogItem('maintenance', 'Under maintenance', 'السيارة في الصيانة'),
    CatalogItem(other, 'Other', 'سبب آخر'),
  ];

  static List<CatalogItem> forKind(RequestKind kind) =>
      kind == RequestKind.hotel ? hotel : car;
}
