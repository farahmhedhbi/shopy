import 'package:flutter/material.dart';
import 'package:test_app/core/constant/app_color.dart';
import 'package:test_app/core/functions/validators_filed.dart';
import 'package:test_app/presentation/widgets/auth_field.dart';
import 'package:test_app/presentation/widgets/button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _passwordVisible = false;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sign Up',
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
                AuthField(
                  labelText: 'Name',
                  hintText: 'Your name',
                  controller: _nameController,
                  validator: ValidatorsFiled.validateName,
                ),
                const SizedBox(height: 20),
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
                  onEyePressed: (){
                    setState(() {
                      _passwordVisible = ! _passwordVisible ;
                    });
                  },
                ),
                const SizedBox(height: 30),
                PrimaryButton(
                  text: 'Sign Up',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Handle sign up
                    }
                  },
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    const Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "or sign up with",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    SecondaryButton(
                      urlImage: 'assets/images/logo/google.png',
                      onPressed: () {},
                    ),
                    SecondaryButton(
                      urlImage: 'assets/images/logo/facebook.png',
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Center(
                  child: Text(
                    "Already have an account? Sign In.",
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