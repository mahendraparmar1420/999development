class CreateUserRequest {
  String? userEmail;
  String? userLogin;
  String? username;
  String? userPass;
  String? email;
  String? userNicename;
  String? displayName;
  String? phone;
  String? firstName;
  String? lastName;

  CreateUserRequest(
      {this.userEmail,
        this.userLogin,
        this.username,
        this.userPass,
        this.email,
        this.userNicename,
        this.displayName,
        this.phone,
        this.firstName,
        this.lastName});

  CreateUserRequest.fromJson(Map<String, dynamic> json) {
    userEmail = json['user_email'];
    userLogin = json['user_login'];
    username = json['username'];
    userPass = json['user_pass'];
    email = json['email'];
    userNicename = json['user_nicename'];
    displayName = json['display_name'];
    phone = json['phone '];
    firstName = json['first_name'];
    lastName = json['last_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_email'] = this.userEmail;
    data['user_login'] = this.userLogin;
    data['username'] = this.username;
    data['user_pass'] = this.userPass;
    data['email'] = this.email;
    data['user_nicename'] = this.userNicename;
    data['display_name'] = this.displayName;
    data['phone '] = this.phone;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    return data;
  }
}
