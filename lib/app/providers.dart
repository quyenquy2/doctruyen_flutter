import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config/app_config.dart';
import '../data/repositories/demo_repository.dart';
import '../data/repositories/firebase_repository.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/story_repository.dart';

/// Selects the data source: Firebase or Demo (see [AppConfig.useFirebase]).
final demoRepositoryProvider = Provider<DemoRepository>((ref) => DemoRepository());

final firebaseRepositoryProvider = Provider<FirebaseRepository>((ref) => FirebaseRepository());

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AppConfig.useFirebase
      ? ref.watch(firebaseRepositoryProvider)
      : ref.watch(demoRepositoryProvider);
});

final storyRepositoryProvider = Provider<StoryRepository>((ref) {
  return AppConfig.useFirebase
      ? ref.watch(firebaseRepositoryProvider)
      : ref.watch(demoRepositoryProvider);
});
