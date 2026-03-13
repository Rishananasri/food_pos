class ComboItem {
  final String name;
  final String image;
  final double price;
  bool selected; 
  
  ComboItem({
    required this.name,
    required this.image,
    required this.price,
    this.selected = false,
  });
}