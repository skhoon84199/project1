class AppUser {
  final String uid;
  final String nickname;
  final int level;
  final int exp;

  AppUser({
    required this.uid,
    required this.nickname,
    this.level = 1,
    this.exp = 0,
  });

  Map<String, dynamic> toMap() => {
        "uid": uid,
        "nickname": nickname,
        "level": level,
        "exp": exp,
      };

  factory AppUser.fromMap(Map<String, dynamic> data) {
    return AppUser(
      uid: data["uid"],
      nickname: data["nickname"],
      level: data["level"] ?? 1,
      exp: data["exp"] ?? 0,
    );
  }
}
