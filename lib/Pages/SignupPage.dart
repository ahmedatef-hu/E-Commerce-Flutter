import 'package:e_commerce/Auth/Authprovider.dart';
import 'package:e_commerce/Components/Customtextformfield.dart';
import 'package:e_commerce/Pages/LogInPage.dart';
import 'package:e_commerce/Provider/PasswordProvider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  GlobalKey<FormState> FormKey = GlobalKey();
  SignupPage({super.key});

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
            margin: EdgeInsets.only(top: 70, bottom: 30),
            child: Column(
              crossAxisAlignment: .center,
              children: [
                Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 40, fontWeight: .bold),
                ),
                Text("Create Your account"),
              ],
            ),
          ),
          Form(
            key: FormKey,
            child: Column(
              crossAxisAlignment: .center,
              children: [
                Customtextformfield(
                  Label: "UserName",
                  Hint: "Ahmed Atef",
                  controller: nameController,
                  prefixIcon: Icon(Icons.person_outline),
                  validator: (value) {
                    if (value == null) {
                      return "Can't be null";
                    }
                    if (value.isEmpty) {
                      return "Cant be Empty";
                    }
                  },
                ),

                Customtextformfield(
                  Label: "Phone",
                  Hint: "0123456789",
                  controller: phoneController,
                  prefixIcon: Icon(Icons.call_outlined),
                  validator: (value) {
                    if (value == null) {
                      return "Can't be null";
                    }
                    if (value.isEmpty) {
                      return "Cant be Empty";
                    }
                  },
                ),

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

                Customtextformfield(
                  obscureText: passwordproviderObj.isConfirmPasswordObscure,
                  Label: "Confirm Password",
                  Hint: "",
                  controller: confirmPasswordController,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () {
                      passwordproviderObj.toggleConfirmPassword();
                    },
                    icon: Icon(
                      passwordproviderObj.isConfirmPasswordObscure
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
                    if (value != passwordController.text) {
                      return "Passwords don't match";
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
                              await authproviderObj.SignUpProvider(
                                name: nameController.text,
                                phone: phoneController.text,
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
                                    builder: (context) => LoginPage(),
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
                            "Sign Up",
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
                  margin: EdgeInsets.symmetric(horizontal: 60),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("OR"),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: Colors.teal, width: 2.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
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
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            "Sign Up With Google",
                            style: TextStyle(color: Colors.teal),
                          ),
                          style: TextButton.styleFrom(),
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
                      Text("Already have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Log In",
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
