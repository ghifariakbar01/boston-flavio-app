class Cart {
  int? id;
  String? createdAt;
  String? updatedAt;
  List<CartProduct>? products;
  int? totalPrice;
  List<CartItems>? items;

  Cart({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.products,
    this.totalPrice,
    this.items,
  });

  Cart.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['products'] != null) {
      products = <CartProduct>[];
      json['products'].forEach((v) {
        products!.add(CartProduct.fromJson(v));
      });
    }
    totalPrice = json['total_price'];
    if (json['items'] != null) {
      items = <CartItems>[];
      json['items'].forEach((v) {
        items!.add(CartItems.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    data['total_price'] = totalPrice;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CartProduct {
  String? productId;
  String? productQty;

  CartProduct({this.productId, this.productQty});

  CartProduct.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    productQty = json['product_qty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_id'] = productId;
    data['product_qty'] = productQty;
    return data;
  }
}

class CartItems {
  String? productId;
  String? productQty;
  String? title;
  String? pict;
  int? price;

  CartItems({
    this.productId,
    this.productQty,
    this.title,
    this.pict,
    this.price,
  });

  CartItems.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    productQty = json['product_qty'];
    title = json['title'];
    pict = json['pict'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_id'] = productId;
    data['product_qty'] = productQty;
    data['title'] = title;
    data['pict'] = pict;
    data['price'] = price;
    return data;
  }
}
