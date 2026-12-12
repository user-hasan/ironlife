import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ironlife/app/app.dart';

/// Application entry point.
///
/// All configuration lives in `lib/app/` and `lib/core/`; keep this
/// file limited to bootstrapping (binding + ProviderScope).
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: IronlifeApp()));
}
