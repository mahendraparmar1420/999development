class SelectedProductResponse {
  int? iD;
  String? title;
  String? content;
  String? date;
  String? author;
  String? price;
  String? image;

  SelectedProductResponse(
      {this.iD,
        this.title,
        this.content,
        this.date,
        this.author,
        this.price,
        this.image});

  SelectedProductResponse.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    title = json['title'];
    content = json['content'];
    date = json['date'];
    author = json['author'];
    price = json['price'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ID'] = this.iD;
    data['title'] = this.title;
    data['content'] = this.content;
    data['date'] = this.date;
    data['author'] = this.author;
    data['price'] = this.price;
    data['image'] = this.image;
    return data;
  }
}
