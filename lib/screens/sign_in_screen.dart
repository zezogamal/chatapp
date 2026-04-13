import 'package:chatapp/constants.dart';
import 'package:chatapp/helpers/Show_Snack_Bar.dart';
import 'package:chatapp/screens/chat_screen.dart';
import 'package:chatapp/screens/sign_up_screen.dart';
import 'package:chatapp/widgets/custom_button.dart';
import 'package:chatapp/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignInScreen extends StatefulWidget {
   SignInScreen({super.key});
static String id= "SignInScreen";
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
GlobalKey<FormState> formkey = GlobalKey();
String? email,password;
bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Form(
        key: formkey,
        child: Scaffold(
          backgroundColor: Kprimarycolor,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView(
              children: [
               const SizedBox(height: 75,),
                Image(image: AssetImage('assets/images/scholar.png'),
                height: 100,
                ),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Scholar Chat",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "pacifico",
                        fontSize: 32,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),
                Row(
                  children: [
                    Text(
                      "Sign in ",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                    
                  ],
                 
                ),
                const SizedBox(height: 15),
                CustomTextField( onChanged: (data) {
                    email = data;
                  },
                  hintText: "Email"),
                const SizedBox(height: 10),
                CustomTextField(
                  obscureText: true,
                  onChanged: (data) {
                    password = data;
                  },
                  hintText: "Password"),
                const SizedBox(height: 20),
                CustomButton(
onTap: () async {
                    if (formkey.currentState!.validate()) {
                      isLoading = true;
                      setState(() {});
        try {
      await LoginUser();
      Navigator.pushNamed(context, ChatScreen.id,arguments: email);
        } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        ShowSnackBar(context,"No user found for that email.");
      } else if (e.code == 'wrong-password') {
        ShowSnackBar(context,"Wrong password provided for that user.");
      }
        }

        catch (e) {
         ShowSnackBar(context, "there was an error");
        }
        
          isLoading = false;
         setState(() {});
        
      }else{}
                  },
                  text: "Sign in",)
                ,

              
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(color: Colors.white),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, "SignUpScreen");
                          }
                          ,
                          child: Text(
                            " Sign up",
                            style: TextStyle(color: Color(0xffC7EDE6)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 75),
              ],
            ),
            
          ),
          
        ),
      ),
    );
  }
 

  Future<void> LoginUser() async {
    UserCredential user = await FirebaseAuth.instance
        .signInWithEmailAndPassword(
          email: email!,
          password: password!,
        );
  }
}
