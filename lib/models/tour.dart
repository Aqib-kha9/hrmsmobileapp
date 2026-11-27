class Tour {
  final int id;
  final String tourCode;
  final String title;
  final String? description;
  final String? fromLocation;
  final String? toLocation;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final double advanceAmount;
  final String? rejectionReason;
  final String? approverName;
  final DateTime? approvedAt;
  final String? rejecterName;
  final DateTime? rejectedAt;
  final DateTime? createdAt;

  const Tour({
    required this.id,
    required this.tourCode,
    required this.title,
    this.description,
    this.fromLocation,
    this.toLocation,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.advanceAmount = 0.0,
    this.rejectionReason,
    this.approverName,
    this.approvedAt,
    this.rejecterName,
    this.rejectedAt,
    this.createdAt,
  });

  factory Tour.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(dynamic d) {
      if (d == null) return DateTime.now();
      if (d is DateTime) return d;
      return DateTime.tryParse(d.toString()) ?? DateTime.now();
    }

    DateTime? parseDateNullable(dynamic d) {
      if (d == null) return null;
      if (d is DateTime) return d;
      return DateTime.tryParse(d.toString());
    }

    String? extractName(dynamic obj) {
      if (obj == null) return null;
      if (obj is Map<String, dynamic>) {
        return obj['name'] as String? ?? obj['first_name'] as String?;
      }
      return obj.toString();
    }

    return Tour(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      tourCode: json['tour_code'] as String? ?? json['tourCode'] as String? ?? 'TOUR',
      title: json['title'] as String? ?? 'Tour',
      description: json['description'] as String?,
      fromLocation: json['from_location'] as String? ?? json['fromLocation'] as String?,
      toLocation: json['to_location'] as String? ?? json['toLocation'] as String?,
      startDate: parseDate(json['start_date'] ?? json['startDate']),
      endDate: parseDate(json['end_date'] ?? json['endDate']),
      status: (json['status'] as String? ?? 'pending').toLowerCase(),
      advanceAmount: double.tryParse(json['advance_amount']?.toString() ?? json['advanceAmount']?.toString() ?? '0') ?? 0.0,
      rejectionReason: json['rejection_reason'] as String? ?? json['rejectionReason'] as String?,
      approverName: extractName(json['approver']),
      approvedAt: parseDateNullable(json['approved_at'] ?? json['approvedAt']),
      rejecterName: extractName(json['rejecter']),
      rejectedAt: parseDateNullable(json['rejected_at'] ?? json['rejectedAt']),
      createdAt: parseDateNullable(json['created_at'] ?? json['createdAt']),
    );
  }

  int get durationDays {
    final diff = endDate.difference(startDate).inDays;
    return diff >= 0 ? diff + 1 : 1;
  }

  bool get isPending => status == 'pending';
  bool get isApproved => status == 'approved';
  bool get isActive => status == 'active';
  bool get isRejected => status == 'rejected';
  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';

  String get routeDisplay {
    final from = fromLocation?.trim().isNotEmpty == true ? fromLocation! : 'Base Office';
    final to = toLocation?.trim().isNotEmpty == true ? toLocation! : 'On-site';
    return '$from ➔ $to';
  }

  String get statusDisplay {
    switch (status) {
      case 'active':
        return 'Active (On Tour)';
      case 'approved':
        return 'Approved';
      case 'pending':
        return 'Pending Approval';
      case 'rejected':
        return 'Declined';
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status.toUpperCase();
    }
  }
}
