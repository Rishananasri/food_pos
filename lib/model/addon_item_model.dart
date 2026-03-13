class AddOnItem {
  final String name;
  final String image;
  final double price;
  bool selected;

  AddOnItem({
    required this.name,
    required this.image,
    required this.price,
    this.selected = false,
  });
}