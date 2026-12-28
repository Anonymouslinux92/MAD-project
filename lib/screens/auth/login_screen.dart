import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../routes.dart';
import '../../utils/validators.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  Future<void> run(Future<void> Function() action) async {
    setState(() => loading = true);
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      debugPrint('Auth error: ${e.code} ${e.message}');
      const cancelled = ['web-context-canceled', 'popup-closed-by-user'];
      if (mounted && !cancelled.contains(e.code)) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(authErrorMessage(e.code))));
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  void login() {
    if (!formKey.currentState!.validate()) return;
    run(() async {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
    });
  }

  void googleSignIn() {
    run(() async {

      if (kIsWeb) {
        final provider = GoogleAuthProvider();

        await FirebaseAuth.instance.signInWithPopup(provider);

      } else {

        final GoogleSignInAccount googleUser =
        await GoogleSignIn.instance.authenticate();

        final GoogleSignInAuthentication googleAuth =
            googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        await FirebaseAuth.instance.signInWithCredential(credential);
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Login')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration:  InputDecoration(labelText: 'Email'),
                validator: validateEmail,
              ),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: 'Password'),
                validator: validatePassword,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(
                      context, AppRoutes.forgotPassword),
                  child: Text('Forgot Password?'),
                ),
              ),
              if (loading)
                Center(child: CircularProgressIndicator())
              else ...[
                ElevatedButton(onPressed: login, child: Text('Login')),
                SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: googleSignIn,
                  icon: Icon(Icons.account_circle),
                  label: Text('Sign in with Google'),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.signup),
                  child: Text("Don't have an account? Sign up"),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
