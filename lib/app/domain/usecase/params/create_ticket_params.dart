class CreateTicketParams {
  CreateTicketParams({
    required this.userId,
    required this.title,
    required this.body,
  });

  final int userId;
  final String title;
  final String body;

  Map<String, dynamic> toJson() {
    return {'userId': userId, 'title': title, 'body': body};
  }
}
