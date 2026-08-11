class InventoryItemModel {
  final String id;
  final String name;
  final String code;
  final String category;
  final int stock;
  final String unit;
  final int minStock;
  final double pricePerUnit;

  InventoryItemModel({
    required this.id,
    required this.name,
    required this.code,
    required this.category,
    required this.stock,
    required this.unit,
    required this.minStock,
    this.pricePerUnit = 12.50,
  });

  InventoryItemModel copyWith({
    String? id,
    String? name,
    String? code,
    String? category,
    int? stock,
    String? unit,
    int? minStock,
    double? pricePerUnit,
  }) {
    return InventoryItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      unit: unit ?? this.unit,
      minStock: minStock ?? this.minStock,
      pricePerUnit: pricePerUnit ?? this.pricePerUnit,
    );
  }
}
