import 'package:e_commerce/Auth/Authprovider.dart';
import 'package:e_commerce/Pages/HomePage.dart';
import 'package:e_commerce/Pages/LogInPage.dart';
import 'package:e_commerce/Pages/SignupPage.dart';
import 'package:e_commerce/Provider/CartProvider.dart';
import 'package:e_commerce/Provider/PasswordProvider.dart';
import 'package:e_commerce/Provider/ProductProvider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Authprovider()),
        ChangeNotifierProvider(create: (context) => PasswordProvider()),
        ChangeNotifierProvider(create: (context) => Productprovider()),
        ChangeNotifierProvider(create: (context) => Cartprovider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}
