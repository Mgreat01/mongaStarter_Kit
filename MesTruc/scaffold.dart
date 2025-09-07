// tools/scaffold.dart
import 'dart:io';

void main() {
  final List<String> directories = [
    'lib/business/models/user',
    'lib/business/services/user',
    'lib/framework/user',
    'lib/pages/users',
    'lib/utils',
    'test',
  ];

  final Map<String, String> files = {
    'lib/main.dart': _mainContent,
    'lib/routers.dart': _routerContent,
    'lib/utils/env.dart': _envContent,
    'lib/business/models/user/user_model.dart': _userModelContent,
    'lib/business/services/user/user_service.dart': _abstractUserServiceContent,
    'lib/framework/user/user_service_impl.dart': _userServiceImplContent,
    'lib/pages/users/user_state.dart': _userStateContent,
    'lib/pages/users/user_controller.dart': _userControllerContent,
    'lib/pages/users/user_page.dart': _userPageContent,
    'test/user_service_test.dart': _userTestContent,
  };

  for (var dir in directories) {
    Directory(dir).createSync(recursive: true);
  }

  files.forEach((path, content) {
    File(path).writeAsStringSync(content);
  });

  print('✅ Scaffolding User généré avec succès !');
}

// --- Place ici le contenu complet des constantes _mainContent, _routerContent, ... etc.
// Pour simplification, je ne les recopie pas ici, mais dans ton code Dart elles doivent être définies
