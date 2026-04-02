// Copyright (c) 2024, ION Network Mobile
// Production entry point

import 'package:ion_network_mobile/app/view/app.dart';
import 'package:ion_network_mobile/bootstrap.dart';
import 'package:ion_network_mobile/core/utils/constants.dart';

void main() {
  bootstrap(
    () => const App(),
    environment: Environment.production,
  );
}
