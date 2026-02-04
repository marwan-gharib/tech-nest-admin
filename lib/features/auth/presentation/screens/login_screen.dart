import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/utils/auth/auth_notifire.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tech_nest_admin/core/widgets/custom_input_field.dart';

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
        body: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 17, vertical: 20),
            children: [
              Center(
                child: Text(
                  "Admin Login",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: 100),
              CustomInputField(
                controller: _email,
                lable: "E-mail Address",
                hint: "example@email.com",
                keyboardType: TextInputType.emailAddress,
                validator: _emailValditor,
              ),
              const SizedBox(height: 22),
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
                    sl<AuthNotifire>().login();
                  } else if (state is AuthFailed) {
                    customSnackBar(context, message: state.message);
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    );
                  }
                  return ElevatedButton(
                    onPressed: _onPressedSignUp,
                    child: Text(
                      "Login",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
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
