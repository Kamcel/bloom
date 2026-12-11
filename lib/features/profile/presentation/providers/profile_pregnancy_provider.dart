import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profilePregnancyProvider = StreamProvider.autoDispose((ref) {
  final repository = ref.watch(pregnancyRepositoryProvider);
  return repository.watchPregnancy();
});
