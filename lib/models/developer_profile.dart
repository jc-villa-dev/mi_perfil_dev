import 'package:mi_perfil_dev/models/skill.dart';

class DeveloperProfile {
  const DeveloperProfile({
    required this.name,
    required this.role,
    required this.bio,
    required this.yearsExperience,
    required this.skills,
    this.location,
    this.email,
    this.githubHandle,
  });

  final String name;
  final String role;
  final String bio;
  final int yearsExperience;
  final List<Skill> skills;
  final String? location;
  final String? email;
  final String? githubHandle;

  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return '';
    }
    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
