import 'package:examino/features/auth/signup/controller/signup_controller.dart';
import 'package:examino/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class SignupScreen extends GetView<SignupController>{
  
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height / 100;
    final w = size.width / 100;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFF004419),
      appBar: AppBar(
        leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.blue,),
          onPressed: () { Get.offNamed(AppRoutes.LOGIN); },

        ),
      ),
      body: SafeArea(
          child: Center(
              child: Container(
                  height: 60 * h,
                  width: 85 * w,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.green.withOpacity(1),
                    border: BoxBorder.all(
                      color: Colors.green.shade700,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        blurRadius: 20,
                        blurStyle: BlurStyle.outer,
                      )
                    ]
                  ),
                  padding: EdgeInsets.only(top: 4*h, left: 5*w, right: 5*w),
                  child: SingleChildScrollView(
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'Get Prepared With Examino!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                          Center(
                            child: Text(
                              'Signup Here',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),

                          SizedBox(height: 6*h,),

                          TextFormField(
                            controller: controller.emailController,
                            decoration: InputDecoration(
                              hintText: 'Email',
                              hintStyle: TextStyle(
                                color: Colors.white
                              ),
                              prefixIcon: Icon(Icons.email_outlined, color: Colors.white,),
                              fillColor: Colors.white,
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                            cursorColor: Colors.white,
                            validator: controller.emailValidator,
                          ),

                          SizedBox(height: 2*h,),

                          TextFormField(
                            controller: controller.nameController,
                            decoration: InputDecoration(
                              hintText: 'name',
                              hintStyle: TextStyle(
                                  color: Colors.white
                              ),
                              prefixIcon: Icon(Icons.person_outline, color: Colors.white,),
                              enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.white,
                                  ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                              cursorColor: Colors.white,
                            validator: controller.nameValidator,
                          ),

                          SizedBox(height: 2*h,),

                          TextFormField(
                            controller: controller.usernameController,
                            decoration: InputDecoration(
                              hintText: 'username',
                              hintStyle: TextStyle(
                                  color: Colors.white
                              ),
                              prefixIcon: Icon(Icons.verified_user, color: Colors.white,),
                              enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.white,
                                  ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                              cursorColor: Colors.white,
                            validator: controller.usernameValidator
                          ),

                          SizedBox(height: 2*h,),

                          TextFormField(
                            controller: controller.passwordController,
                            decoration: InputDecoration(
                              hintText: 'password',
                              hintStyle: TextStyle(
                                  color: Colors.white
                              ),
                              prefixIcon: Icon(Icons.lock_outline, color: Colors.white,),
                              enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.white,
                                  ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                            obscureText: true,
                              cursorColor: Colors.white,
                            validator: controller.passwordValidator,
                          ),

                          SizedBox(height: 4*h,),

                          Obx(() {
                            return OutlinedButton(
                              onPressed: controller.isLoading.value ? null :
                                    () {
                                  if (controller.formKey.currentState!.validate()) {
                                    controller.signup();
                                  }
                                },
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(Colors.white),
                              ),
                              child: Text(
                                'Signup',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            );
                          })
                        ],
                      ),
                    ),
                  ),
                ),
            ),
      ),
    );
  }


}