import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:notes/controller/logincontroller.dart';
import 'package:notes/view/components/custombuttonform.dart';
import 'package:notes/view/components/customtext.dart';
import 'package:notes/view/components/customtextfield.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Gap(80),
            Image.asset("assets/logo.jpg", height: 150, width: 150),
            Gap(20),
            TextForm(text: "Login ", size: 25, fontweight: FontWeight.bold),
            Gap(30),
            TextForm(text: "  Email", size: 18, fontweight: FontWeight.bold),
            Gap(10),
            CustomTextFormField(
              hint: "email@gmail.com",
              controller: controller.emailController,
              validator: (val) {
                if (val == null || val.isEmpty) return "can't be empty";
                return null;
              },
            ),
            Gap(20),
            TextForm(text: "  Password", size: 18, fontweight: FontWeight.bold),
            Gap(10),
            Obx(
              () => CustomTextFormField(
                hint: "*****",
                controller: controller.passwordController,
                obscureText: controller.isPasswordHidden.value,
                validator: (val) {
                  if (val == null || val.isEmpty) return "can't be empty";
                  return null;
                },
                suffixIcon: IconButton(
                  onPressed: controller.togglePasswordVisibility,
                  icon: Icon(
                    controller.isPasswordHidden.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.orange.shade400,
                  ),
                ),
              ),
            ),
            Gap(10),
            GestureDetector(
              onTap: () => controller.resetPassword(),
              child: TextForm(
                text: "Forgot Password?",
                color: Colors.orange.shade300,
                align: TextAlign.right,
                fontweight: FontWeight(500),
              ),
            ),
            Gap(15),
            Obx(
              () => ButtonForm(
                height: 50,
                color: Colors.orange.shade700,
                onpressed: controller.isLoading.value
                    ? () {}
                    : () => controller.loginWithEmail,
                child: controller.isLoading.value
                    ? SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : TextForm(
                        text: "Login",
                        size: 20,
                        fontweight: FontWeight(500),
                        color: Colors.white,
                      ),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            Gap(10),
            ButtonForm(
              height: 50,
              color: Colors.white,
              onpressed: controller.isLoading.value
                  ? () {}
                  : () => controller.loginWithGoogle(),
              child: controller.isLoading.value
                  ? SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.orange.shade700,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextForm(
                          text: "Login With Google",
                          fontweight: FontWeight(500),
                        ),
                        Gap(5),
                        Image.asset("assets/google.png", height: 20, width: 20),
                      ],
                    ),
              borderRadius: BorderRadius.circular(30),
            ),
            Gap(15),
            GestureDetector(
              onTap: () {
                Get.offAndToNamed("/signup");
              },
              child: Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  children: [
                    TextSpan(
                      text: "Don't have an account ? ",
                      style: TextStyle(fontSize: 16),
                    ),
                    TextSpan(
                      text: "Register",
                      style: TextStyle(
                        fontWeight: FontWeight(500),
                        color: Colors.orange,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
