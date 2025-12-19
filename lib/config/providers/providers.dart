import 'package:provider/provider.dart';

import '../../features/user/presentation/controller/user_controller.dart';

class AppProviders {
 static final providers = [ChangeNotifierProvider(create: (_) => UserProvider())];
}
