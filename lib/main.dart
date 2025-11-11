import 'package:exdb/viewmodel/cliente_viewmodel.dart';
import 'package:exdb/viewmodel/cidade_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view/login_view.dart';
import 'view/lista_cliente.dart';
import 'viewmodel/auth_viewmodel.dart';
import 'viewmodel/camera_viewmodel.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'view/camera_test_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),

        ChangeNotifierProvider(create: (_) => ClienteViewModel()..init()),
        ChangeNotifierProvider(create: (_) => CidadeViewModel()..init()),
        Provider(create: (_) => CameraViewModel()..inicializarCamera()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Clientes',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
    );
  }
}
