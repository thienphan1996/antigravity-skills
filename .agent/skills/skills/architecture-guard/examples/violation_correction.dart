/// --- VIOLATION EXAMPLE ---
/// Problem: Repositories instantiated in widgets, business logic in UI, setState usage.

class BadProfileWidget extends StatefulWidget {
  const BadProfileWidget({super.key});

  @override
  State<BadProfileWidget> createState() => _BadProfileWidgetState();
}

class _BadProfileWidgetState extends State<BadProfileWidget> {
  // VIOLATION: Hardcoded repo instantiation
  final repo = ProfileRepository();
  String name = 'Loading...';

  @override
  void initState() {
    super.initState();
    // VIOLATION: API call in initState
    repo.fetchName().then((val) {
      if (mounted) setState(() => name = val); // VIOLATION: setState instead of provider
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(name);
  }
}

/// --- CORRECTION (Architecture Guard) ---
/// Solution: Extract to Notifier, inject repo via provider, use ConsumerWidget.

class ProfileNotifier extends AsyncNotifier<String> {
  @override
  Future<String> build() async {
    // VIOLATION FIX: Use provider injection
    final repo = ref.watch(profileRepositoryProvider);
    return repo.fetchName();
  }
}

final profileNotifierProvider = AsyncNotifierProvider<ProfileNotifier, String>(ProfileNotifier.new);

class GoodProfileWidget extends ConsumerWidget {
  const GoodProfileWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nameAsync = ref.watch(profileNotifierProvider);

    // VIOLATION FIX: Proper AsyncValue handling, no business logic
    return nameAsync.when(
      data: (name) => Text(name),
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error: $e'),
    );
  }
}
