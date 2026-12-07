class PostModel {
  const PostModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: json['id'] as int? ?? 0,
    userId: json['userId'] as int? ?? 0,
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
  );

  final int id;
  final int userId;
  final String title;
  final String body;

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'userId': userId,
    'title': title,
    'body': body,
  };
}

class CommentModel {
  const CommentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
    id: json['id'] as int? ?? 0,
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
    body: json['body'] as String? ?? '',
  );

  final int id;
  final String name;
  final String email;
  final String body;
}

class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.city,
    required this.company,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> address =
        json['address'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final Map<String, dynamic> company =
        json['company'] as Map<String, dynamic>? ?? <String, dynamic>{};
    return UserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      website: json['website'] as String? ?? '',
      city: address['city'] as String? ?? '',
      company: company['name'] as String? ?? '',
    );
  }

  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String city;
  final String company;
}

class TodoModel {
  TodoModel({required this.id, required this.title, required this.completed});

  factory TodoModel.fromJson(Map<String, dynamic> json) => TodoModel(
    id: json['id'] as int? ?? 0,
    title: json['title'] as String? ?? '',
    completed: json['completed'] as bool? ?? false,
  );

  final int id;
  final String title;
  bool completed;
}

class AlbumModel {
  const AlbumModel({required this.id, required this.title});

  factory AlbumModel.fromJson(Map<String, dynamic> json) => AlbumModel(
    id: json['id'] as int? ?? 0,
    title: json['title'] as String? ?? '',
  );

  final int id;
  final String title;
}
