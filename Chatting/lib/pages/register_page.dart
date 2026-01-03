import 'package:Chatting/constants.dart';
import 'package:Chatting/helper/show_snack_bar.dart';
import 'package:Chatting/pages/chat_page.dart';
import 'package:Chatting/widgets/custom_button.dart';
import 'package:Chatting/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);
  static String id = 'register page';
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? email;
  String? password;
  bool isLoading = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                const SizedBox(height: 75),
                Image.asset('assets/images/chat.png', height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Chatting',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'pacifico',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 75),
                const Text(
                  'REGISTER',
                  style: TextStyle(fontSize: 24, color: Colors.white , fontFamily: 'LilitaOne'),
                ),
                const SizedBox(height: 20),

                CustomFormTextField(
                  onChanged: (data) => email = data,
                  hitText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 10),
                CustomFormTextField(
                  onChanged: (data) => password = data,
                  hitText: 'Password',
                  obscureText: true,
                ),

                const SizedBox(height: 20),
                CustomButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() => isLoading = true);
                      try {
                        await registerUser();
                        Navigator.pushNamed(context, ChatPage.id);
                        // showSnackBar(context, 'Registered successfully!');
                      } on FirebaseAuthException catch (ex) {
                        if (ex.code == 'weak-password') {
                          showSnackBar(context, 'Weak password');
                        } else if (ex.code == 'email-already-in-use') {
                          showSnackBar(context, 'Email already exists');
                        } else {
                          showSnackBar(context, ex.message ?? 'Firebase error');
                        }
                      } catch (ex) {
                        showSnackBar(context, 'Unexpected error occurred');
                      } finally {
                        setState(() => isLoading = false);
                      }
                    }
                  },
                  text: 'REGISTER',
                ),

                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account ? ',
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Login',
                        style: TextStyle(color: Color(0xffC7EDE6)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> registerUser() async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email!, password: password!);
  }
}
