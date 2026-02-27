import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- DATA LAYER ---
class UserProfile {
  final String name;
  final String email;
  const UserProfile({required this.name, required this.email});
}

final profileRepositoryProvider = Provider((ref) => ProfileRepository());

class ProfileRepository {
  Future<UserProfile> fetchProfile() async {
    await Future.delayed(const Duration(seconds: 1));
    return const UserProfile(name: 'Thien Phan', email: 'thien@example.com');
  }
}

// --- APPLICATION LAYER ---
class ProfileController extends AsyncNotifier<UserProfile> {
  @override
  Future<UserProfile> build() async {
    return ref.read(profileRepositoryProvider).fetchProfile();
  }

  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(profileRepositoryProvider).fetchProfile());
  }
}

final profileControllerProvider = AsyncNotifierProvider<ProfileController, UserProfile>(ProfileController.new);

// --- PRESENTATION LAYER ---
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: profileAsync.when(
        data: (profile) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Name: ${profile.name}'),
              Text('Email: ${profile.email}'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => ref.read(profileControllerProvider.notifier).reload(),
                child: const Text('Reload'),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
