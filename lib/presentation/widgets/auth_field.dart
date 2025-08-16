import 'package:flutter/material.dart';
import 'package:test_app/core/constant/app_color.dart';

class AuthField extends StatelessWidget {
  final String hintText;
  final String labelText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final VoidCallback? onEyePressed;
  final bool showEyeIcon;
  final bool obscureText;
  const AuthField({
    super.key,
    required this.hintText,
    required this.labelText,
    this.controller,
    this.validator,
    this.showEyeIcon=false,
    this.onEyePressed,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 45.0, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: TextStyle(
              color: AppColor.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 303,
            height: 60,
            child: TextFormField(
              controller: controller,
              validator: validator,
              obscureText: obscureText,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: AppColor.white,
                  fontSize: 14,
                ),
                filled: true,
                fillColor: AppColor.grey,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none
                ),
                suffixIcon: showEyeIcon
                    ? IconButton(
                        icon: Image.asset('assets/images/icones/visibilitéIcon.png'),
                        color: AppColor.black,
                        onPressed: onEyePressed,
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}