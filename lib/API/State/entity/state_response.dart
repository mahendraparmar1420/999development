class StateResponse {
  String? code;
  List<States>? states;

  StateResponse({this.code, this.states});

  StateResponse.fromJson(Map<String, dynamic> json) {
    if (json['stateList'] != null) {
      states = <States>[];
      json['stateList'].forEach((v) {
        states!.add(States.fromJson(v));
      });
    }
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (states != null) {
      data['stateList'] = states!.map((v) => v.toJson()).toList();
    }
    data['code'] = code;
    return data;
  }
}

class States {
  String? code;
  String? name;

  States({this.code, this.name});

  States.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['name'] = name;
    return data;
  }
}
