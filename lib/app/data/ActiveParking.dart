class ActiveParking {
  final String ticketId;
  final String location;
  final String zone;
  final String checkIn;
  final String now;
  final int durationHours;
  final int totalPayment;

  ActiveParking({
    required this.ticketId,
    required this.location,
    required this.zone,
    required this.checkIn,
    required this.now,
    required this.durationHours,
    required this.totalPayment,
  });

  factory ActiveParking.fromJson(Map<String, dynamic> json) {
    return ActiveParking(
      ticketId: json['ticket_id'],
      location: json['location'],
      zone: json['zone'],
      checkIn: json['check_in'],
      now: json['now'],
      durationHours: json['duration_hours'],
      totalPayment: json['total_payment'],
    );
  }
}
