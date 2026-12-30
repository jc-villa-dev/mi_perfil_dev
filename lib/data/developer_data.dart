import 'package:flutter/material.dart';
import 'package:mi_perfil_dev/models/developer_profile.dart';
import 'package:mi_perfil_dev/models/skill.dart';

const initialDeveloperProfile = DeveloperProfile(
  name: 'Juan Camilo Villa Osorio',
  role: 'Desarrollador Flutter',
  bio:
      'Apasionado por construir interfaces fluidas, accesibles y mantenibles. '
      'Enfocado en fortalecer mis bases de Dart, Flutter y manejo de estado.',
  yearsExperience: 2,
  location: 'Medellín, Colombia',
  email: 'juan.c@ejemplo.dev',
  githubHandle: '@juanc-dev',
  skills: [
    Skill(
      id: 'flutter',
      name: 'Flutter',
      category: 'Mobile',
      level: 'Intermedio',
      description: 'Creación de UIs multiplataforma con Material 3.',
      icon: Icons.flutter_dash,
      isInitiallyFavorite: true,
    ),
    Skill(
      id: 'dart',
      name: 'Dart',
      category: 'Lenguaje',
      level: 'Intermedio',
      description: 'Null safety, colecciones, programación asíncrona y tipado fuerte.',
      icon: Icons.code_rounded,
      isInitiallyFavorite: true,
    ),
    Skill(
      id: 'riverpod',
      name: 'Riverpod 3',
      category: 'Estado',
      level: 'Básico',
      description: 'Inyección de dependencias y estado reactivo con NotifierProvider.',
      icon: Icons.sync_alt_rounded,
      isInitiallyFavorite: true,
    ),
    Skill(
      id: 'git',
      name: 'Git y GitHub',
      category: 'Herramientas',
      level: 'Intermedio',
      description: 'Control de versiones, ramas, pull requests y revisión de código.',
      icon: Icons.merge_type_rounded,
    ),
    Skill(
      id: 'rest',
      name: 'APIs REST',
      category: 'Backend',
      level: 'Intermedio',
      description: 'Consumo de servicios HTTP, JSON y manejo de errores.',
      icon: Icons.cloud_outlined,
    ),
    Skill(
      id: 'testing',
      name: 'Widget Testing',
      category: 'Calidad',
      level: 'Básico',
      description: 'Pruebas de widgets y verificación de flujos de usuario.',
      icon: Icons.verified_outlined,
    ),
    Skill(
      id: 'sqlite',
      name: 'Persistencia Local',
      category: 'Datos',
      level: 'Básico',
      description: 'Almacenamiento estructurado y preferencias en dispositivo.',
      icon: Icons.storage_rounded,
    ),
    Skill(
      id: 'uiux',
      name: 'Diseño UI/UX',
      category: 'Diseño',
      level: 'Intermedio',
      description: 'Jerarquía visual, contraste, tipografía y diseño responsivo.',
      icon: Icons.palette_outlined,
    ),
  ],
);
