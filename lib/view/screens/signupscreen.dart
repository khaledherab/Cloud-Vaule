import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/state_manager.dart';
import 'package:notes/controller/signupcontroller.dart';
import 'package:notes/view/components/custombuttonform.dart';
import 'package:notes/view/components/customtext.dart';
import 'package:notes/view/components/customtextfield.dart';

class SignUpScreen extends GetView<SignUpController> {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Gap(70),
            Image.asset("assets/logo.jpg", height: 150, width: 150),
            Gap(20),
            TextForm(
              text: "SignUp To Continue ",
              size: 25,
              fontweight: FontWeight.bold,
            ),
            Gap(10),
            TextForm(text: "  UserName", size: 18, fontweight: FontWeight.bold),
            Gap(10),
            CustomTextFormField(
              hint: "name",
              controller: controller.userNameController,
              validator: (val) {
                if (val == null || val.isEmpty) return "can't be empty";
                return null;
              },
            ),
            Gap(20),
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
            Gap(15),
            Obx(
              () => ButtonForm(
                height: 50,
                color: Colors.orange.shade700,
                onpressed: controller.isLoading.value
                    ? () {}
                    : () => controller.signUp(),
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
                        text: "SignUp",
                        size: 20,
                        fontweight: FontWeight(500),
                        color: Colors.white,
                      ),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
