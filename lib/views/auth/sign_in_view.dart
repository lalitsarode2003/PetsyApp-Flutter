import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../controllers/auth_controller.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final AuthController _auth = Get.find();

  // Controllers
  final fullNameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final retypePassC = TextEditingController();
  final phoneC = TextEditingController();

  bool isSignUp = false; // toggle form state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 5.h),

                // Logo
                Image.asset(
                  "assets/images/signInUp_logo.png",
                  width: 60.w,
                  height: 17.h,
                ),

                SizedBox(height: 4.h),

                // 👇 Toggle Image
                GestureDetector(
                  onTap: () {
                    setState(() => isSignUp = !isSignUp);
                  },
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder:
                        (child, anim) =>
                            FadeTransition(opacity: anim, child: child),
                    child: Image.asset(
                      isSignUp
                          ? "assets/images/signUp_logo.png"
                          : "assets/images/signIn_logo.png",
                      key: ValueKey(isSignUp),
                      width: 40.w,
                    ),
                  ),
                ),

                SizedBox(height: 5.h),

                // --- FORM START ---
                AnimatedCrossFade(
                  duration: const Duration(milliseconds: 400),
                  crossFadeState:
                      isSignUp
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                  firstChild: _buildSignInForm(),
                  secondChild: _buildSignUpForm(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- SIGN IN FORM ---
  Widget _buildSignInForm() {
    bool obscureText = true;

    return StatefulBuilder(
      builder:
          (context, setState) => Column(
            key: const ValueKey("signInForm"),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Text(
                  "E-mail",
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 2.h),

              // E-mail field (no icon)
              TextField(
                controller: emailC,
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 1.8.h,
                    horizontal: 4.w,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(
                      color: Colors.black38,
                      width: 2,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 2.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 2.h),

              // Password field with visibility toggle
              TextField(
                controller: passC,
                obscureText: obscureText,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 1.8.h,
                    horizontal: 4.w,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(
                      color: Colors.black38,
                      width: 2,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed:
                        () => setState(() {
                          obscureText = !obscureText;
                        }),
                  ),
                ),
              ),

              SizedBox(height: 6.h),

              // --- Sign In Button ---
              _roundedButton('Sign In', Colors.orange, () async {
                if (emailC.text.trim().isEmpty || passC.text.trim().isEmpty) {
                  Get.snackbar(
                    'Error',
                    'Please enter both email and password',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.orange,
                    colorText: Colors.white,
                  );
                  return;
                }

                try {
                  await _auth.signIn(
                    emailC.text.trim(),
                    passC.text.trim(),
                    fullNameC.text.trim(),
                  );
                } catch (e) {
                  Get.snackbar(
                    'Login Failed',
                    e.toString(),
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
              }),

              SizedBox(height: 8.h),

              // --- OR Divider Text ---
              Center(
                child: Text(
                  "or use one of your social profiles",
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 1.5.h),

              // --- Social Logos Row ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton("assets/images/google_logo.png"),
                  SizedBox(width: 5.w),
                  _socialButton("assets/images/facebook_logo.png"),
                  SizedBox(width: 5.w),
                  _socialButton("assets/images/apple_logo.png"),
                ],
              ),

              SizedBox(height: 2.h),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'This feature will be available soon!',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: const Color.fromARGB(255, 8, 113, 199),
                      fontWeight: FontWeight.w500,
                      decoration:
                          TextDecoration
                              .underline, // optional: makes it look clickable
                    ),
                  ),
                ),
              ),
            ],
          ),
    );
  }

  // --- SIGN UP FORM ---
  Widget _buildSignUpForm() {
    return Column(
      key: const ValueKey("signUpForm"),
      children: [
        _roundedTextField(fullNameC, 'Full Name'),
        SizedBox(height: 2.h),
        _roundedTextField(emailC, 'E-mail'),
        SizedBox(height: 2.h),
        _roundedTextField(passC, 'Password', obscure: true),
        SizedBox(height: 2.h),
        _roundedTextField(retypePassC, 'Re-type Password', obscure: true),
        SizedBox(height: 2.h),
        _roundedTextField(phoneC, 'Phone Number'),
        SizedBox(height: 4.h),
        _roundedButton('Next', Colors.teal, () async {
          if (emailC.text.isEmpty ||
              passC.text.isEmpty ||
              retypePassC.text.isEmpty ||
              fullNameC.text.isEmpty) {
            Get.snackbar(
              'Error',
              'Please fill all fields',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.orange,
              colorText: Colors.white,
            );
            return;
          }

          if (passC.text != retypePassC.text) {
            Get.snackbar(
              'Error',
              'Passwords do not match',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.redAccent,
              colorText: Colors.white,
            );
            return;
          }

          try {
            await _auth.signUp(emailC.text.trim(), passC.text.trim());
          } catch (e) {
            Get.snackbar(
              'Sign Up Failed',
              e.toString(),
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.redAccent,
              colorText: Colors.white,
            );
          }
        }),
      ],
    );
  }

  // --- Reusable rounded text field ---
  Widget _roundedTextField(
    TextEditingController controller,
    String hint, {
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: EdgeInsets.symmetric(vertical: 1.8.h, horizontal: 4.w),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.black38, width: 2),
        ),
        prefixIcon: Icon(
          hint.toLowerCase().contains('email')
              ? Icons.email_outlined
              : hint.toLowerCase().contains('password')
              ? Icons.lock_outline
              : hint.toLowerCase().contains('name')
              ? Icons.person_outline
              : hint.toLowerCase().contains('phone')
              ? Icons.phone_android
              : Icons.email_outlined,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _roundedButton(String text, Color color, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 6.5.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  // --- Social Button Widget ---
  Widget _socialButton(String assetPath) {
    return GestureDetector(
      onTap: () {
        Get.snackbar(
          'Coming Soon',
          'This feature will be available soon!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          //shape: BoxShape.circle,
          //border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        child: Image.asset(assetPath, width: 15.w, height: 15.w),
      ),
    );
  }
}
