import 'package:flutter/material.dart';
import 'package:test_app/core/constant/app_color.dart';
import 'package:test_app/core/functions/validators_filed.dart';
import 'package:test_app/views/widgets/auth_field.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isChecked = false;
  final _formKey = GlobalKey<FormState>();
  bool _passwordVisible = false;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sign In',
          style: TextStyle(
            color: AppColor.black,
            fontSize: 26,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Please fill E-mail & password to login your shopy Application account',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: AppColor.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                AuthField(
                  labelText: 'Email',
                  hintText: 'votre@email.com',
                  controller: _emailController,
                  validator: ValidatorsFiled.validateEmail,
                ),
                const SizedBox(height: 20),
                AuthField(
                  labelText: 'Password',
                  hintText: '••••••',
                  controller: _passwordController,
                  validator: ValidatorsFiled.validatePassword,
                  showEyeIcon: true,
                  obscureText: !_passwordVisible,
                  onEyePressed: () {
                    setState(() {
                      _passwordVisible = !_passwordVisible;
                    });
                  },
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _isChecked,
                        onChanged: (value) =>
                            setState(() => _isChecked = value ?? false),
                        fillColor: WidgetStateProperty.resolveWith<Color>(
                            (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return Colors.green;
                          }
                          return Colors.white;
                        }),
                      ),
                      const SizedBox(width: 130),
                      const Text(
                        "Forgot password?",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColor.black,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // PrimaryButton(
                //   text: 'Sign In',
                //   onPressed: () {
                //     if (_formKey.currentState!.validate()) {
                //       // Handle sign in
                //     }
                //   },
                // ),
                const SizedBox(height: 40),
                const Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "or sign In with",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    // SecondaryButton(
                    //   urlImage: 'assets/images/logo/google.png',
                    //   onPressed: () {},
                    // ),
                    // SecondaryButton(
                    //   urlImage: 'assets/images/logo/facebook.png',
                    //   onPressed: () {},
                    // ),
                  ],
                ),
                const SizedBox(height: 30),
                Center(
                  child: Text(
                    "Already have an account? Sign Up.",
                    style: TextStyle(
                      color: AppColor.black.withOpacity(0.6),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
