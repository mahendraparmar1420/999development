class ShippingListResponse {
  String? id;
  String? methodId;
  int? instanceId;
  String? label;
  String? cost;
  List<Null>? taxes;
  int? shippingTax;

  ShippingListResponse(
      {this.id,
        this.methodId,
        this.instanceId,
        this.label,
        this.cost,
        this.taxes,
        this.shippingTax});

  ShippingListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    methodId = json['method_id'];
    instanceId = json['instance_id'];
    label = json['label'];
    cost = json['cost'];
    if (json['taxes'] != null) {
      taxes = <Null>[];
      json['taxes'].forEach((v) {
        //taxes!.add(new Null.fromJson(v));
      });
    }
    shippingTax = json['shipping_tax'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['method_id'] = this.methodId;
    data['instance_id'] = this.instanceId;
    data['label'] = this.label;
    data['cost'] = this.cost;
    if (this.taxes != null) {
      //data['taxes'] = this.taxes!.map((v) => v.toJson()).toList();
    }
    data['shipping_tax'] = this.shippingTax;
    return data;
  }
}
