class CouponsListResponse {
  int? id;
  String? code;
  String? amount;
  String? dateCreated;
  String? dateCreatedGmt;
  String? dateModified;
  String? dateModifiedGmt;
  String? discountType;
  String? description;
  String? dateExpires;
  String? dateExpiresGmt;
  int? usageCount;
  bool? individualUse;
  List<int>? productIds;
  List<int>? excludedProductIds;
  String? usageLimit;
  String? usageLimitPerUser;
  String? limitUsageToXItems;
  bool? freeShipping;
  List<String>? productCategories;
  List<String>? excludedProductCategories;
  bool? excludeSaleItems;
  String? minimumAmount;
  String? maximumAmount;
  List<String>? emailRestrictions;
  List<String>? usedBy;
  List<String>? metaData;
  Links? lLinks;

  CouponsListResponse(
      {this.id,
        this.code,
        this.amount,
        this.dateCreated,
        this.dateCreatedGmt,
        this.dateModified,
        this.dateModifiedGmt,
        this.discountType,
        this.description,
        this.dateExpires,
        this.dateExpiresGmt,
        this.usageCount,
        this.individualUse,
        this.productIds,
        this.excludedProductIds,
        this.usageLimit,
        this.usageLimitPerUser,
        this.limitUsageToXItems,
        this.freeShipping,
        this.productCategories,
        this.excludedProductCategories,
        this.excludeSaleItems,
        this.minimumAmount,
        this.maximumAmount,
        this.emailRestrictions,
        this.usedBy,
        this.metaData,
        this.lLinks});

  CouponsListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    amount = json['amount'];
    dateCreated = json['date_created'];
    dateCreatedGmt = json['date_created_gmt'];
    dateModified = json['date_modified'];
    dateModifiedGmt = json['date_modified_gmt'];
    discountType = json['discount_type'];
    description = json['description'];
    dateExpires = json['date_expires'];
    dateExpiresGmt = json['date_expires_gmt'];
    usageCount = json['usage_count'];
    individualUse = json['individual_use'];
    usageLimit = json['usage_limit'];
    usageLimitPerUser = json['usage_limit_per_user'];
    limitUsageToXItems = json['limit_usage_to_x_items'];
    freeShipping = json['free_shipping'];
    excludeSaleItems = json['exclude_sale_items'];
    minimumAmount = json['minimum_amount'];
    maximumAmount = json['maximum_amount'];
    lLinks = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
    // if (json['email_restrictions'] != null) {
    //   emailRestrictions = <Null>[];
    //   json['email_restrictions'].forEach((v) {
    //     emailRestrictions!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['used_by'] != null) {
    //   usedBy = <Null>[];
    //   json['used_by'].forEach((v) {
    //     usedBy!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['meta_data'] != null) {
    //   metaData = <Null>[];
    //   json['meta_data'].forEach((v) {
    //     metaData!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['product_ids'] != null) {
    //   productIds = <int>[];
    //   json['product_ids'].forEach((v) {
    //     productIds!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['excluded_product_ids'] != null) {
    //   excludedProductIds = <Null>[];
    //   json['excluded_product_ids'].forEach((v) {
    //     excludedProductIds!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['product_categories'] != null) {
    //   productCategories = <Null>[];
    //   json['product_categories'].forEach((v) {
    //     productCategories!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['excluded_product_categories'] != null) {
    //   excludedProductCategories = <Null>[];
    //   json['excluded_product_categories'].forEach((v) {
    //     excludedProductCategories!.add(new Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['amount'] = this.amount;
    data['date_created'] = this.dateCreated;
    data['date_created_gmt'] = this.dateCreatedGmt;
    data['date_modified'] = this.dateModified;
    data['date_modified_gmt'] = this.dateModifiedGmt;
    data['discount_type'] = this.discountType;
    data['description'] = this.description;
    data['date_expires'] = this.dateExpires;
    data['date_expires_gmt'] = this.dateExpiresGmt;
    data['usage_count'] = this.usageCount;
    data['individual_use'] = this.individualUse;
    data['usage_limit'] = this.usageLimit;
    data['usage_limit_per_user'] = this.usageLimitPerUser;
    data['limit_usage_to_x_items'] = this.limitUsageToXItems;
    data['free_shipping'] = this.freeShipping;
    data['exclude_sale_items'] = this.excludeSaleItems;
    data['minimum_amount'] = this.minimumAmount;
    data['maximum_amount'] = this.maximumAmount;
    if (this.lLinks != null) {
      data['_links'] = this.lLinks!.toJson();
    }
    // if (this.productIds != null) {
    //   data['product_ids'] = this.productIds!.map((v) => v.toJson()).toList();
    // }
    // if (this.excludedProductIds != null) {
    //   data['excluded_product_ids'] =
    //       this.excludedProductIds!.map((v) => v.toJson()).toList();
    // }
    // if (this.usedBy != null) {
    //   data['used_by'] = this.usedBy!.map((v) => v.toJson()).toList();
    // }
    // if (this.metaData != null) {
    //   data['meta_data'] = this.metaData!.map((v) => v.toJson()).toList();
    // }
    // if (this.emailRestrictions != null) {
    //   data['email_restrictions'] =
    //       this.emailRestrictions!.map((v) => v.toJson()).toList();
    // }
    // if (this.productCategories != null) {
    //   data['product_categories'] =
    //       this.productCategories!.map((v) => v.toJson()).toList();
    // }
    // if (this.excludedProductCategories != null) {
    //   data['excluded_product_categories'] =
    //       this.excludedProductCategories!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Links {
  List<Self>? self;
  // List<Collection>? collection;

  Links({this.self,
    // this.collection
  });

  Links.fromJson(Map<String, dynamic> json) {
    if (json['self'] != null) {
      self = <Self>[];
      json['self'].forEach((v) {
        self!.add(new Self.fromJson(v));
      });
    }
    // if (json['collection'] != null) {
    //   collection = <Collection>[];
    //   json['collection'].forEach((v) {
    //     collection!.add(new Collection.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.self != null) {
      data['self'] = this.self!.map((v) => v.toJson()).toList();
    }
    // if (this.collection != null) {
    //   data['collection'] = this.collection!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Self {
  String? href;

  Self({this.href});

  Self.fromJson(Map<String, dynamic> json) {
    href = json['href'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['href'] = this.href;
    return data;
  }
}
