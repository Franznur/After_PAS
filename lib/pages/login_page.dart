import 'package:flutter/material.dart';
import 'package:flutter_pas/component/textField.dart';
import 'package:flutter_pas/component/textField2.dart';
import 'package:flutter_pas/controller/login_controller.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SACENG STORE"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          const Text(
            "лорин по ты выходить",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            child: MyTextfield(
              myHint: "Усернаме",
              txtController: controller.txtUsername,
              radius: 10,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            child: MyTextfield2(
              myHint: "Пассворд",
              txtController: controller.txtPassword,
              radius: 10,
              isPassword: true,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text("саси хуи ты пассворд?"),
            ),
          ),

          const SizedBox(height: 30),

          Obx(
            ()=> controller.isLoading.value
            ? Center(child: CircularProgressIndicator(),)
            : Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: () {
                controller.login();
              },
              child: const Text("Вы Логины"),
            ),
          ),
          ),
          
          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Не Могу один ачоунте?"),
              TextButton(
                onPressed: () {},
                child: const Text("Выходит"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}