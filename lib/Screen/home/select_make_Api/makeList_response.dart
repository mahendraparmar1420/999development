class MakeListResponse {
  String? termId;
  String? name;
  String?   slug;

  MakeListResponse({this.termId, this.name, this.slug});

  MakeListResponse.fromJson(Map<String, dynamic> json) {
    termId = json['term_id'];
    name = json['name'];
    slug = json['slug'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['term_id'] = this.termId;
    data['name'] = this.name;
    data['slug'] = this.slug;
    return data;
  }
}
