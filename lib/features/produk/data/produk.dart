class Produk {
  int? id;
  String? createdAt;
  String? updatedAt;
  String? productTitle;
  String? productDescription;
  int? reviewAvg;
  int? reviewCount;
  int? productPrice;
  List<String>? productVarian;
  List<String>? productSizes;
  List<String>? productPicts;

  String get productCategory => productTitle?.split(" ").last ?? "";

  Produk({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.productTitle,
    this.productDescription,
    this.reviewAvg,
    this.reviewCount,
    this.productPrice,
    this.productVarian,
    this.productSizes,
    this.productPicts,
  });

  Produk.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    productTitle = json['product_title'];
    productDescription = json['product_description'];
    reviewAvg = json['review_avg'];
    reviewCount = json['review_count'];
    productPrice = json['product_price'];
    productVarian = json['product_varian'].cast<String>();
    productSizes = json['product_sizes'].cast<String>();
    productPicts = json['product_picts'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['product_title'] = this.productTitle;
    data['product_description'] = this.productDescription;
    data['review_avg'] = this.reviewAvg;
    data['review_count'] = this.reviewCount;
    data['product_price'] = this.productPrice;
    data['product_varian'] = this.productVarian;
    data['product_sizes'] = this.productSizes;
    data['product_picts'] = this.productPicts;
    return data;
  }
}
