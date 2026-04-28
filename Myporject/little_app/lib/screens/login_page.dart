import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';
import 'signup_page.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;
  bool loading = false;

  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Error"),
          content: Text("Email and Password required"),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    final token = await ApiService.login(
      email: email,
      password: password,
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (token != null) {
      await AuthService.saveToken(token);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomePage(),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Login Failed"),
          content: const Text(
            "User not registered. Please signup first.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SignupPage(),
                  ),
                );
              },
              child: const Text("Signup"),
            ),
          ],
        ),
      );
    }
  }

  InputDecoration inputStyle(
      String hint,
      IconData icon, {
        Widget? suffix,
      }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: Colors.indigo,
      ),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Colors.indigo,
          width: 1.5,
        ),
      ),
    );
  }

  Widget socialButton(
      Widget icon,
      String text,
      ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF4A4F52), // deep grey
                  Color(0xFFC7CCCD), // light grey
                ],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [

                  const SizedBox(height: 1),

                  /// Logo
                    Image.asset(
                      "assets/images/checklogo.png",
                      height: 160,
                      width: 165,
                      fit: BoxFit.contain,
                    ),

                  const SizedBox(height: 12),

                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Login to continue to your account",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 22),

                  /// Login Card
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: .92,
                      ),
                      borderRadius:
                      BorderRadius.circular(28),
                      border: Border.all(
                        color: Colors.white70,
                        width: 1.2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 25,
                          spreadRadius: 1,
                          color: Colors.black26,
                          offset: Offset(0,8),
                        )
                      ],
                    ),
                    child: Column(
                      children: [

                        TextField(
                          controller: emailController,
                          decoration: inputStyle(
                            "Enter Email",
                            Icons.email_outlined,
                          ),
                        ),

                        const SizedBox(height: 17),

                        TextField(
                          controller:
                          passwordController,
                          obscureText: obscure,
                          decoration: inputStyle(
                            "Password",
                            Icons.lock_outline,
                            suffix: IconButton(
                              icon: Icon(
                                obscure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.indigo,
                              ),
                              onPressed: () {
                                setState(() {
                                  obscure =
                                  !obscure;
                                });
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed:
                            loading
                                ? null
                                : loginUser,
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              Colors.indigo,
                              elevation: 6,
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    16),
                              ),
                            ),
                            child: loading
                                ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                                : const Text(
                              "Login",
                              style: TextStyle(
                                color:
                                Colors.white,
                                fontSize: 17,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        const Row(
                          children: [
                            Expanded(
                                child: Divider()),
                            Padding(
                              padding:
                              EdgeInsets.symmetric(
                                  horizontal:
                                  12),
                              child: Text("OR"),
                            ),
                            Expanded(
                                child: Divider()),
                          ],
                        ),

                        const SizedBox(height:18),

                        socialButton(
                          Image.asset(
                            "assets/images/google_logo.png",
                            height: 24,
                          ),
                          "Continue with Google",
                        ),

                        const SizedBox(height:14),

                        socialButton(
                          const Icon(
                            Icons.apple,
                            color: Colors.black,
                          ),
                          "Continue with Apple",
                        ),

                        const SizedBox(height:25),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Don't have account? ",
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const SignupPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Create Account",
                                style: TextStyle(
                                  color:
                                  Colors.indigo,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}