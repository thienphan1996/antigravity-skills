import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// --- CODE TO TEST ---
final dataRepositoryProvider = Provider((ref) => DataRepository());

class DataRepository {
  Future<String> fetchData() async => 'Real Data';
}

class DataController extends AsyncNotifier<String> {
  @override
  Future<String> build() async {
    return ref.watch(dataRepositoryProvider).fetchData();
  }

  Future<void> updateData() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(dataRepositoryProvider).fetchData());
  }
}

final dataControllerProvider = AsyncNotifierProvider<DataController, String>(DataController.new);

/// --- MOCK / FAKE ---
class FakeRepository implements DataRepository {
  bool shouldFail = false;
  @override
  Future<String> fetchData() async {
    if (shouldFail) throw Exception('API Error');
    return 'Fake Data';
  }
}

/// --- THE TEST (Validated by test_coverage_guard) ---
void main() {
  late FakeRepository fakeRepo;
  late ProviderContainer container;

  setUp(() {
    fakeRepo = FakeRepository();
    container = ProviderContainer(overrides: [dataRepositoryProvider.overrideWithValue(fakeRepo)]);
  });

  tearDown(() => container.dispose());

  test('DataController emits data from repository on build', () async {
    final state = await container.read(dataControllerProvider.future);
    expect(state, 'Fake Data');
  });

  test('DataController handles error state correctly', () async {
    fakeRepo.shouldFail = true;

    // Trigger build with failure
    final controller = container.read(dataControllerProvider.notifier);
    await controller.updateData();

    final state = container.read(dataControllerProvider);
    expect(state, isA<AsyncError>());
    expect(state.error.toString(), contains('API Error'));
  });
}
