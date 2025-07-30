// lib/models/disaster_report.dart

class DisasterReport {
  final int id;
  final String title;
  final String description;
  final String disasterType;
  final String severityLevel;
  final String status;
  final double latitude;
  final double longitude;
  final String? locationName;
  final String? address;
  final int estimatedAffected;
  final String? weatherCondition;
  final String? teamName;
  final int reportedBy;
  final int? assignedTo;
  final Map<String, dynamic>? metadata;
  final DateTime incidentTimestamp;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ReportImage> images;

  DisasterReport({
    required this.id,
    required this.title,
    required this.description,
    required this.disasterType,
    required this.severityLevel,
    required this.status,
    required this.latitude,
    required this.longitude,
    this.locationName,
    this.address,
    required this.estimatedAffected,
    this.weatherCondition,
    this.teamName,
    required this.reportedBy,
    this.assignedTo,
    this.metadata,
    required this.incidentTimestamp,
    required this.createdAt,
    required this.updatedAt,
    required this.images,
  });

  factory DisasterReport.fromJson(Map<String, dynamic> json) {
    return DisasterReport(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      disasterType: json['disaster_type'] ?? '',
      severityLevel: json['severity_level'] ?? '',
      status: json['status'] ?? '',
      latitude: double.tryParse(json['latitude']?.toString() ?? '0') ?? 0.0,
      longitude: double.tryParse(json['longitude']?.toString() ?? '0') ?? 0.0,
      locationName: json['location_name'],
      address: json['address'],
      estimatedAffected: json['estimated_affected'] ?? 0,
      weatherCondition: json['weather_condition'],
      teamName: json['team_name'],
      reportedBy: json['reported_by'] ?? 0,
      assignedTo: json['assigned_to'],
      metadata: json['metadata'] as Map<String, dynamic>?,
      incidentTimestamp: DateTime.parse(
          json['incident_timestamp'] ?? DateTime.now().toIso8601String()),
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(
          json['updated_at'] ?? DateTime.now().toIso8601String()),
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => ReportImage.fromJson(imageJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'disaster_type': disasterType,
      'severity_level': severityLevel,
      'status': status,
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'location_name': locationName,
      'address': address,
      'estimated_affected': estimatedAffected,
      'weather_condition': weatherCondition,
      'team_name': teamName,
      'reported_by': reportedBy,
      'assigned_to': assignedTo,
      'metadata': metadata,
      'incident_timestamp': incidentTimestamp.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'images': images.map((image) => image.toJson()).toList(),
    };
  }
}

class ReportImage {
  final int id;
  final int reportId;
  final String imageUrl;
  final String? thumbnailUrl;
  final String? caption;
  final int? fileSize;
  final int uploadOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  ReportImage({
    required this.id,
    required this.reportId,
    required this.imageUrl,
    this.thumbnailUrl,
    this.caption,
    this.fileSize,
    required this.uploadOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ReportImage.fromJson(Map<String, dynamic> json) {
    return ReportImage(
      id: json['id'] ?? 0,
      reportId: json['report_id'] ?? 0,
      imageUrl: json['image_url'] ?? '',
      thumbnailUrl: json['thumbnail_url'],
      caption: json['caption'],
      fileSize: json['file_size'],
      uploadOrder: json['upload_order'] ?? 0,
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(
          json['updated_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'report_id': reportId,
      'image_url': imageUrl,
      'thumbnail_url': thumbnailUrl,
      'caption': caption,
      'file_size': fileSize,
      'upload_order': uploadOrder,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
