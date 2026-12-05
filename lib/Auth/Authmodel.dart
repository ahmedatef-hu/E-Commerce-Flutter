class Authmodel {
  final bool status;
  final String message;

  Authmodel({required this.status, required this.message});

  factory Authmodel.fromJson(Map<String, dynamic> json) {
    return Authmodel(status: json["status"], message: json["message"]);
  }
}
