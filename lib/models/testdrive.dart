class TestDrive {
  final int? testDriveId;
  final int? dealerCarId;
  final int dealerId;
  final int? guestId;
  final DateTime scheduledAt;
  final String? feedback;

  TestDrive({
    this.testDriveId,
    this.dealerCarId,
    required this.dealerId,
    this.guestId,
    required this.scheduledAt,
    this.feedback,
  });

  factory TestDrive.fromJson(Map<String, dynamic> json) {
    return TestDrive(
      testDriveId: json['TestDriveId'],
      dealerCarId: json['DealerCarId'],
      dealerId: json['DealerId'],
      guestId: json['GuestId'],
      scheduledAt: DateTime.parse(json['ScheduledAt']),
      feedback: json['Feedback'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TestDriveId': testDriveId,
      'DealerCarId': dealerCarId,
      'DealerId': dealerId,
      'GuestId': guestId,
      'ScheduledAt': scheduledAt.toIso8601String(),
      'Feedback': feedback ?? "",
    };
  }
}
