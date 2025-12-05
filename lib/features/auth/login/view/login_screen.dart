import 'package:examino/features/auth/login/controller/login_controller.dart';
import 'package:examino/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class LoginScreen extends GetView<LoginController>{

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                height: 400,
                width: 600,
                color: Colors.transparent,
                margin: EdgeInsets.only(top: 300, left: 50, right: 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: controller.usernameController,
                      decoration: InputDecoration(labelText: 'Username or Email'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter username or email';
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 10,),

                    TextFormField(
                      controller: controller.passwordController,
                      obscureText: true,
                      decoration: InputDecoration(labelText: 'Password'),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Password required';
                        return null;
                      },
                    ),

                    SizedBox(height: 60,),

                    Obx(() => Center(
                      child: ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : () {
                          if (_formKey.currentState!.validate()) {
                            controller.login();
                          }
                        },
                        child: controller.isLoading.value
                            ? CircularProgressIndicator()
                            : Text('Login'),
                      ),
                    )),

                    SizedBox(height: 10,),

                    Center(
                      child: GestureDetector(
                        child: Text(
                            "Don't have Account, Signup Here",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                          ),
                        ),
                        onTap: () {
                          Get.toNamed(AppRoutes.SIGNUP);
                        },
                      ),
                    )
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

}