import 'dart:developer';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/theme/app_text_styles.dart';
import 'package:tech_nest_admin/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tech_nest_admin/features/auth/presentation/widgets/custom_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _email;
  late final TextEditingController _password;

  late final GlobalKey<FormState> _formKey;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController();
    _password = TextEditingController();

    _formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    super.dispose();
    _email.dispose();
    _password.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.whiteBackground,
        body: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 17, vertical: 20),
            children: [
              Center(child: Text("Admin Login", style: AppTextStyles.headline)),
              SizedBox(height: 100),

              CustomInputField(
                controller: _email,
                lable: "E-mail Address",
                hint: "example@email.com",
                keyboardType: TextInputType.emailAddress,
                validator: _emailValditor,
              ),
              CustomInputField(
                controller: _password,
                lable: "Password",
                hint: "* " * 8,
                keyboardType: TextInputType.visiblePassword,
                isPassword: true,
                validator: _passwordValditor,
              ),
              SizedBox(height: 45),
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    log("${sl<CacheService>().get(ApiKeys.token)}");
                    context.go(RouterConsts.categoriesScreenPath);
                  } else if (state is AuthFailed) {
                    log(state.message);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          state.message,
                          textAlign: TextAlign.center,
                        ),
                        dismissDirection: DismissDirection.none,
                        backgroundColor: AppColors.eye,
                        padding: EdgeInsets.all(15),
                        behavior: SnackBarBehavior.floating,
                        margin: EdgeInsets.only(
                          bottom: 20,
                          left: 30,
                          right: 30,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        duration: Duration(seconds: 1),
                        width: null,
                      ),
                      snackBarAnimationStyle: AnimationStyle(
                        duration: Duration(seconds: 1),
                        reverseDuration: Duration(seconds: 1),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  return ElevatedButton(
                    onPressed: _onPressedSignUp,
                    child: Text("Login", style: AppTextStyles.buttonStyle),
                  );
                },
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  void _onPressedSignUp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().login(
        params: AuthParams(email: _email.text, password: _password.text),
      );
    }
  }

  String? _emailValditor(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter your email address";
    } else if (!EmailValidator.validate(_email.text)) {
      return "Please enter a valid email address";
    }
    return null;
  }

  String? _passwordValditor(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter your password";
    } else if (_password.text.length < 8) {
      return "Password must be at least 8 characters";
    }
    return null;
  }
}
