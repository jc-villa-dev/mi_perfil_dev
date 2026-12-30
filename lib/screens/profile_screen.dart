import 'package:flutter/material.dart';
import 'package:mi_perfil_dev/models/developer_profile.dart';
import 'package:mi_perfil_dev/models/skill.dart';
import 'package:mi_perfil_dev/screens/profile_detail_screen.dart';
import 'package:mi_perfil_dev/widgets/profile_header.dart';
import 'package:mi_perfil_dev/widgets/section_header.dart';
import 'package:mi_perfil_dev/widgets/skill_card.dart';
import 'package:mi_perfil_dev/widgets/theme_toggle_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.profile});

  final DeveloperProfile profile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final Set<String> _favoriteIds;

  @override
  void initState() {
    super.initState();
    _favoriteIds = widget.profile.skills
        .where((skill) => skill.isInitiallyFavorite)
        .map((skill) => skill.id)
        .toSet();
  }

  List<Skill> get _favoriteSkills => widget.profile.skills
      .where((skill) => _favoriteIds.contains(skill.id))
      .toList();

  void _toggleFavorite(String skillId) {
    setState(() {
      if (_favoriteIds.contains(skillId)) {
        _favoriteIds.remove(skillId);
      } else {
        _favoriteIds.add(skillId);
      }
    });
  }

  void _openDetail() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ProfileDetailScreen(
          profile: widget.profile,
          favoriteSkills: _favoriteSkills,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil Dev'),
        actions: const [ThemeToggleButton()],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            ProfileHeader(
              profile: widget.profile,
              favoriteCount: _favoriteIds.length,
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Tecnologías y habilidades',
              badgeText: '${_favoriteIds.length} favoritas',
            ),
            const SizedBox(height: 12),
            for (final skill in widget.profile.skills) ...[
              SkillCard(
                skill: skill,
                isFavorite: _favoriteIds.contains(skill.id),
                onToggleFavorite: () => _toggleFavorite(skill.id),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openDetail,
        icon: const Icon(Icons.arrow_forward_rounded),
        label: const Text('Ver resumen'),
      ),
    );
  }
}
