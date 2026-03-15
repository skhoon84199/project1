import 'dart:math';

String generateNickname() {
  final adjectives = ["따뜻한", "푸른", "고요한", "새벽의", "은은한", "잔잔한"];
  final nouns = ["달빛", "고래", "숲", "별", "햇살", "바람", "파도", "고양이"];
  final rand = Random();

  return "${adjectives[rand.nextInt(adjectives.length)]}${nouns[rand.nextInt(nouns.length)]}${rand.nextInt(99)}";
}
