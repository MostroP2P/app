import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/services/identity_service.dart';

/// Why the session has no identity, or null (issue #981): what
/// [IdentityService.problem] holds, for widgets to watch.
final identityProblemProvider = Provider<IdentityProblem?>((ref) {
  final problem = IdentityService.problem;
  problem.addListener(ref.invalidateSelf);
  ref.onDispose(() => problem.removeListener(ref.invalidateSelf));
  return problem.value;
});
