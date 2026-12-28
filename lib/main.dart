import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'firebase_options.dart'; // created by: flutterfire configure
import 'models/customer.dart';
import 'models/receipt.dart';
import 'routes.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/cart/cart_screen.dart';
import 'screens/customer/customer_list_screen.dart';
import 'screens/payment/payment_screen.dart';
import 'screens/product/add_product_screen.dart';
import 'screens/product/product_list_screen.dart';
import 'screens/receipt/receipt_history_screen.dart';
import 'screens/receipt/receipt_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);

  if(!kIsWeb){
    await GoogleSignIn.instance.initialize();
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: AuthGate(),
      routes: {
        AppRoutes.signup: (context) => SignupScreen(),
        AppRoutes.forgotPassword: (context) => ForgotPasswordScreen(),
        AppRoutes.products: (context) => ProductListScreen(),
        AppRoutes.addProduct: (context) => AddProductScreen(),
        AppRoutes.cart: (context) =>CartScreen(),
        AppRoutes.customers: (context) => CustomerListScreen(),
        AppRoutes.receiptHistory: (context) => ReceiptHistoryScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.payment) {
          final customer = settings.arguments as Customer;
          return MaterialPageRoute(
              builder: (context) => PaymentScreen(customer: customer));
        }
        if (settings.name == AppRoutes.receipt) {
          final receipt = settings.arguments as Receipt;
          return MaterialPageRoute(
              builder: (context) => ReceiptScreen(receipt: receipt));
        }
        return null;
      },
    );
  }
}


class AuthGate extends StatelessWidget {
   AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return  Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        return snapshot.hasData
            ?  ProductListScreen()
            :  LoginScreen();
      },
    );
  }
}
