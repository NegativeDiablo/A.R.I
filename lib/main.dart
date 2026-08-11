import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/ftth_provider.dart';
import 'providers/ari_provider.dart';
import 'screens/login_screen.dart';
import 'services/supabase_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(const OptiFiberApp());
}

class OptiFiberApp extends StatelessWidget {
  const OptiFiberApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FTTHProvider()),
        ChangeNotifierProvider(create: (_) => AriProvider()),
      ],
      child: MaterialApp(
        title: 'A.R.I. OptiFiber 360 Pro',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const LoginScreen(),
      ),
    );
  }
}
