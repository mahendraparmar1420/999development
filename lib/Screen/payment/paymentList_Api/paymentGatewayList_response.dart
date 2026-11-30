class PaymentMethodListResponse {
  String? id;
  String? title;
  String? description;
  String? methodTitle;
  // String? order;
  // bool? enabled;
  // String? methodTitle;
  // String? methodDescription;
  // List<String>? methodSupports;
  // bool? needsSetup;
  // String? settingsUrl;
  // Links? lLinks;
  ///
  // Settings? settings;
  // List<Null>? postInstallScripts;
  // Null? connectionUrl;
  // Null? setupHelpText;
  // List<Null>? requiredSettingsKeys;

  PaymentMethodListResponse({this.id,
    this.title,
    this.description,
    this.methodTitle
    // this.order,
    // this.enabled,
    // this.methodTitle,
    // this.methodDescription,
    // this.methodSupports,
    // this.needsSetup,
    // this.settingsUrl,
    // this.lLinks
    ///
    // this.connectionUrl,
    // this.setupHelpText,
    // this.requiredSettingsKeys,
    // this.postInstallScripts,
    // this.settings,
   });

  PaymentMethodListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    methodTitle = json['method_title'];
    // order = json['order'];
    // enabled = json['enabled'];
    // methodTitle = json['method_title'];
    // methodDescription = json['method_description'];
    // methodSupports = json['method_supports'].cast<String>();
    // needsSetup = json['needs_setup'];
    //
    // settingsUrl = json['settings_url'];
    // lLinks = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
    ///

    // settings = json['settings'] != null ? new Settings.fromJson(json['settings']) : null;

    // connectionUrl = json['connection_url'];
    // setupHelpText = json['setup_help_text'];
    // if (json['required_settings_keys'] != null) {
    //   requiredSettingsKeys = <Null>[];
    //   json['required_settings_keys'].forEach((v) { requiredSettingsKeys!.add(new Null.fromJson(v)); });
    // }
    // if (json['post_install_scripts'] != null) {
    //   postInstallScripts = <Null>[];
    //   json['post_install_scripts'].forEach((v) { postInstallScripts!.add(new Null.fromJson(v)); });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['method_title'] = this.methodTitle;
    // data['order'] = this.order;
    // data['enabled'] = this.enabled;
    // data['method_title'] = this.methodTitle;
    // data['method_description'] = this.methodDescription;
    // data['method_supports'] = this.methodSupports;
    // // if (this.settings != null) {
    // //   data['settings'] = this.settings!.toJson();
    // // }
    // data['needs_setup'] = this.needsSetup;
    //
    // data['settings_url'] = this.settingsUrl;
    // if (this.lLinks != null) {
    //   data['_links'] = this.lLinks!.toJson();
    // }
    return data;
  }
  ///
    // data['connection_url'] = this.connectionUrl;
    // data['setup_help_text'] = this.setupHelpText;
    // if (this.requiredSettingsKeys != null) {
    //   data['required_settings_keys'] = this.requiredSettingsKeys!.map((v) => v.toJson()).toList();
    // }
    // if (this.postInstallScripts != null) {
    //   data['post_install_scripts'] = this.postInstallScripts!.map((v) => v.toJson()).toList();
    // }

}

// class Settings {
//   Title? title;
//   Title? instructions;
//
//   Settings({this.title, this.instructions});
//
//   Settings.fromJson(Map<String, dynamic> json) {
//     title = json['title'] != null ? new Title.fromJson(json['title']) : null;
//     instructions = json['instructions'] != null ? new Title.fromJson(json['instructions']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.title != null) {
//       data['title'] = this.title!.toJson();
//     }
//     if (this.instructions != null) {
//       data['instructions'] = this.instructions!.toJson();
//     }
//     return data;
//   }
// }

// class Title {
//   String? id;
//   String? label;
//   String? description;
//   String? type;
//   String? value;
//   String? default;
//   String? tip;
//   String? placeholder;
//
//   Title({this.id, this.label, this.description, this.type, this.value, this.default, this.tip, this.placeholder});
//
// Title.fromJson(Map<String, dynamic> json) {
// id = json['id'];
// label = json['label'];
// description = json['description'];
// type = json['type'];
// value = json['value'];
// default = json['default'];
// tip = json['tip'];
// placeholder = json['placeholder'];
// }

// Map<String, dynamic> toJson() {
// final Map<String, dynamic> data = new Map<String, dynamic>();
// data['id'] = this.id;
// data['label'] = this.label;
// data['description'] = this.description;
// data['type'] = this.type;
// data['value'] = this.value;
// data['default'] = this.default;
// data['tip'] = this.tip;
// data['placeholder'] = this.placeholder;
// return data;
// }
// }
//
// class Links {
// List<Self>? self;
// // List<Collection>? collection;
//
// Links({this.self,
// // this.collection
// });
//
// Links.fromJson(Map<String, dynamic> json) {
// if (json['self'] != null) {
// self = <Self>[];
// json['self'].forEach((v) { self!.add(new Self.fromJson(v)); });
// }
// // if (json['collection'] != null) {
// // collection = <Collection>[];
// // json['collection'].forEach((v) { collection!.add(new Collection.fromJson(v)); });
// // }
// }
//
// Map<String, dynamic> toJson() {
// final Map<String, dynamic> data = new Map<String, dynamic>();
// if (this.self != null) {
// data['self'] = this.self!.map((v) => v.toJson()).toList();
// }
// // if (this.collection != null) {
// // data['collection'] = this.collection!.map((v) => v.toJson()).toList();
// // }
// return data;
// }
// }
//
// class Self {
// String? href;
//
// Self({this.href});
//
// Self.fromJson(Map<String, dynamic> json) {
// href = json['href'];
// }
//
// Map<String, dynamic> toJson() {
// final Map<String, dynamic> data = new Map<String, dynamic>();
// data['href'] = this.href;
// return data;
// }
// }

// class Settings {
// Title? title;
// Title? instructions;
//
// Settings({this.title, this.instructions});
//
// Settings.fromJson(Map<String, dynamic> json) {
// title = json['title'] != null ? new Title.fromJson(json['title']) : null;
// instructions = json['instructions'] != null ? new Title.fromJson(json['instructions']) : null;
// }
//
// Map<String, dynamic> toJson() {
// final Map<String, dynamic> data = new Map<String, dynamic>();
// if (this.title != null) {
// data['title'] = this.title!.toJson();
// }
// if (this.instructions != null) {
// data['instructions'] = this.instructions!.toJson();
// }
// return data;
// }
// }
