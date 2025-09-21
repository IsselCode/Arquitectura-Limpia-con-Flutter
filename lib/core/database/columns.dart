// PRODUCT TABLE
class TableProductColumns {
  static const String TABLE = 'product';
  static const String ID = 'id';
  static const String TITLE = 'title';
  static const String PRICE = 'price';
  static const String DESCRIPTION = 'description';
  static const String CATEGORY = 'category';
  static const String IMAGE = 'image';
}

// RATING TABLE
class TableRatingColumns {
  static const String TABLE = 'rating';
  static const String PRODUCT_ID = 'product_id';
  static const String RATE = 'rate';
  static const String COUNT = 'count';
}