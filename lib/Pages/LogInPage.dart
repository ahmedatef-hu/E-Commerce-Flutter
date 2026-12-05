import 'package:e_commerce/Auth/Authprovider.dart';
import 'package:e_commerce/Components/Customtextformfield.dart';
import 'package:e_commerce/Pages/HomePage.dart';
import 'package:e_commerce/Pages/SignupPage.dart';
import 'package:e_commerce/Provider/PasswordProvider.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> FormKey = GlobalKey();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    PasswordProvider passwordproviderObj = Provider.of<PasswordProvider>(
      context,
    );
    Authprovider authproviderObj = Provider.of<Authprovider>(context);
    return Scaffold(
      body: Column(
        crossAxisAlignment: .center,
        children: [
          Container(
            margin: EdgeInsets.only(top: 180, bottom: 30),
            child: Column(
              crossAxisAlignment: .center,
              children: [
                Text(
                  "Log In",
                  style: TextStyle(fontSize: 40, fontWeight: .bold),
                ),
                Text("Enter Your credential to login"),
              ],
            ),
          ),
          Form(
            key: FormKey,
            child: Column(
              crossAxisAlignment: .center,
              children: [
                Customtextformfield(
                  Label: "Email",
                  Hint: "e.g Ahmed@gmail.com",
                  controller: emailController,
                  prefixIcon: Icon(Icons.mail_outline),
                  validator: (value) {
                    if (value == null) {
                      return "Can't be null";
                    }
                    if (value.isEmpty) {
                      return "Cant be Empty";
                    }
                    if (!value.contains("@")) {
                      return "Invalid Email Format";
                    }
                  },
                ),

                Customtextformfield(
                  obscureText: passwordproviderObj.isPasswordObscure,
                  Label: "Password",
                  Hint: "",
                  controller: passwordController,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () {
                      passwordproviderObj.togglePassword();
                    },
                    icon: Icon(
                      passwordproviderObj.isPasswordObscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                  validator: (value) {
                    if (value == null) {
                      return "Can't be null";
                    }
                    if (value.isEmpty) {
                      return "Cant be Empty";
                    }
                  },
                ),

                Container(
                  margin: EdgeInsets.only(
                    right: 40,
                    left: 40,
                    top: 20,
                    bottom: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            if (FormKey.currentState!.validate()) {
                              await authproviderObj.LoginProvider(
                                password: passwordController.text,
                                email: emailController.text,
                              );
                              if (authproviderObj.authmodel!.status == true) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      authproviderObj.authmodel!.message,
                                    ),
                                  ),
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => HomePage(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      authproviderObj.authmodel!.message,
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          child: Text(
                            "Log In",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text("Don't Have have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(color: Colors.teal),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
