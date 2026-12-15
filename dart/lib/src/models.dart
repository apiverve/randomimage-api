/// Response models for the Random Image API.

/// API Response wrapper.
class RandomimageResponse {
  final String status;
  final dynamic error;
  final RandomimageData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  RandomimageResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory RandomimageResponse.fromJson(Map<String, dynamic> json) => RandomimageResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? RandomimageData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Random Image API.

class RandomimageData {
  String? category;
  num? count;
  List<RandomimageDataImagesItem>? images;
  String? expiresAt;

  RandomimageData({
    this.category,
    this.count,
    this.images,
    this.expiresAt,
  });

  factory RandomimageData.fromJson(Map<String, dynamic> json) => RandomimageData(
      category: json['category'],
      count: json['count'],
      images: (json['images'] as List?)?.map((e) => RandomimageDataImagesItem.fromJson(e)).toList(),
      expiresAt: json['expiresAt'],
    );
}

class RandomimageDataImagesItem {
  String? id;
  String? category;
  String? title;
  String? license;
  String? url;
  num? width;
  num? height;
  String? format;

  RandomimageDataImagesItem({
    this.id,
    this.category,
    this.title,
    this.license,
    this.url,
    this.width,
    this.height,
    this.format,
  });

  factory RandomimageDataImagesItem.fromJson(Map<String, dynamic> json) => RandomimageDataImagesItem(
      id: json['id'],
      category: json['category'],
      title: json['title'],
      license: json['license'],
      url: json['url'],
      width: json['width'],
      height: json['height'],
      format: json['format'],
    );
}

class RandomimageRequest {
  String? category;
  String? size;
  int? width;
  int? height;
  int? count;

  RandomimageRequest({
    this.category,
    this.size,
    this.width,
    this.height,
    this.count,
  });

  Map<String, dynamic> toJson() => {
      if (category != null) 'category': category,
      if (size != null) 'size': size,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (count != null) 'count': count,
    };
}
