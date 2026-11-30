/// Response models for the Tor Node Detector API.

/// API Response wrapper.
class TordetectResponse {
  final String status;
  final dynamic error;
  final TordetectData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TordetectResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TordetectResponse.fromJson(Map<String, dynamic> json) => TordetectResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TordetectData.fromJson(json['data']) : null,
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

/// Response data for the Tor Node Detector API.

class TordetectData {
  String? ipAddress;
  bool? isTor;
  TordetectDataIpdetails? ipDetails;
  bool? parsed;
  String? asn;
  String? asnName;
  bool? isTorRelay;
  TordetectDataRelay? relay;

  TordetectData({
    this.ipAddress,
    this.isTor,
    this.ipDetails,
    this.parsed,
    this.asn,
    this.asnName,
    this.isTorRelay,
    this.relay,
  });

  factory TordetectData.fromJson(Map<String, dynamic> json) => TordetectData(
      ipAddress: json['ipAddress'],
      isTor: json['isTor'],
      ipDetails: json['ipDetails'] != null ? TordetectDataIpdetails.fromJson(json['ipDetails']) : null,
      parsed: json['parsed'],
      asn: json['asn'],
      asnName: json['asnName'],
      isTorRelay: json['isTorRelay'],
      relay: json['relay'] != null ? TordetectDataRelay.fromJson(json['relay']) : null,
    );
}

class TordetectDataIpdetails {
  String? country;
  dynamic region;
  String? timezone;

  TordetectDataIpdetails({
    this.country,
    this.region,
    this.timezone,
  });

  factory TordetectDataIpdetails.fromJson(Map<String, dynamic> json) => TordetectDataIpdetails(
      country: json['country'],
      region: json['region'],
      timezone: json['timezone'],
    );
}

class TordetectDataRelay {
  String? nickname;
  bool? isExit;
  List<String>? flags;
  String? firstSeen;
  String? lastSeen;

  TordetectDataRelay({
    this.nickname,
    this.isExit,
    this.flags,
    this.firstSeen,
    this.lastSeen,
  });

  factory TordetectDataRelay.fromJson(Map<String, dynamic> json) => TordetectDataRelay(
      nickname: json['nickname'],
      isExit: json['isExit'],
      flags: (json['flags'] as List?)?.cast<String>(),
      firstSeen: json['firstSeen'],
      lastSeen: json['lastSeen'],
    );
}

class TordetectRequest {
  String ip;

  TordetectRequest({
    required this.ip,
  });

  Map<String, dynamic> toJson() => {
      'ip': ip,
    };
}
