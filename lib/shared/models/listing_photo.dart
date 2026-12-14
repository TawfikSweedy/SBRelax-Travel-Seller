import 'package:equatable/equatable.dart';

enum ListingPhotoSource {
  /// Picked on this device; uploaded on submit.
  file,

  /// Already on the server (URL).
  network,

  /// Bundled image (dummy data).
  asset,
}

/// A photo or document of a listing in an Add / Edit form.
class ListingPhoto extends Equatable {
  const ListingPhoto({required this.path, required this.source});

  /// Server URLs, bundled `assets/` and other paths (files) as they come.
  factory ListingPhoto.fromPath(String path) => ListingPhoto(
        path: path,
        source: path.startsWith('http')
            ? ListingPhotoSource.network
            : path.startsWith('assets/')
                ? ListingPhotoSource.asset
                : ListingPhotoSource.file,
      );

  final String path;
  final ListingPhotoSource source;

  bool get isNew => source == ListingPhotoSource.file;

  bool get isPdf => path.toLowerCase().endsWith('.pdf');

  String get fileName => path.split(RegExp(r'[/\\]')).last;

  @override
  List<Object?> get props => <Object?>[path, source];
}
