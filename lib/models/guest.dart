class Guest {
  int? guestId;
  String? fullName;
  String? phone;
  String? email;
  String? notes;

  Guest({
    this.guestId,
    this.fullName,
    this.phone,
    this.email,
    this.notes,
  });

  factory Guest.fromJson(Map<String, dynamic> json) {
    return Guest(
      guestId: json['guestId'] as int?,
      fullName: json['fullName'] ?? "",
      phone: json['phone'] ?? "",
      email: json['email'] ?? "",
      notes: json['notes'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "guestId": guestId,
      "fullName": fullName,
      "phone": phone,
      "email": email,
      "notes": notes,
    };
  }
}
