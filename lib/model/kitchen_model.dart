class KitchenNote {
  final String name;
  final String image;
  final String note;
  int quantity; // mutable
  String status; // mutable

  KitchenNote({
    required this.name,
    required this.image,
    required this.note,
    required this.quantity,
    this.status = "Pending",
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'note': note,
      'quantity': quantity,
      'status': status,
    };
  }

  factory KitchenNote.fromMap(Map<String, dynamic> map) {
    return KitchenNote(
      name: map['name'],
      image: map['image'],
      note: map['note'],
      quantity: map['quantity'],
      status: map['status'],
    );
  }
}