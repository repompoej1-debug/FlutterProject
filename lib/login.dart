import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;

  void toggleView() {
    setState(() {
      isLogin = !isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Logo Placeholder (Using an Icon/Circle for demo)
              Center(
                child: Container(
                  height:
                      100, // Slightly increased height to better show the logo details
                  width: 100, // Slightly increased width
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3), // shadow direction: bottom
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      8.0,
                    ), // Adds a small border inside the circle
                    child: Image.asset(
                      'assets/logo-removebg-preview.png',
                      fit: BoxFit.cover, // Ensures the image isn't stretched
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'RideCrew Connect',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Your Motorcycle CommunityHub',
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 40),

              if (!isLogin) ...[
                const Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
                const SizedBox(height: 20),
              ],

              // Input Fields
              customTextField(label: 'Username:'),
              const SizedBox(height: 20),
              customTextField(label: 'Password:', isPassword: true),

              if (!isLogin) ...[
                const SizedBox(height: 20),
                customTextField(label: 'Confirm Password:', isPassword: true),
              ],

              const SizedBox(height: 30),

              // Action Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/home'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6231),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    isLogin ? 'Login' : 'Sign Up',
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              if (isLogin) ...[
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],

              const SizedBox(height: 20),

              // Divider
              Row(
                children: const [
                  Expanded(child: Divider(color: Colors.grey)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('Or'),
                  ),
                  Expanded(child: Divider(color: Colors.grey)),
                ],
              ),

              const SizedBox(height: 20),

              // Google Sign In
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.g_mobiledata,
                  size: 30,
                ), // Placeholder for Google Logo
                label: const Text(
                  'Sign Up with google',
                  style: TextStyle(color: Colors.white),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(color: Colors.white24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Toggle between Login/Signup
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(isLogin ? 'New here?' : 'Already have account?'),
                  TextButton(
                    onPressed: toggleView,
                    child: Text(
                      isLogin ? 'Sign Up' : 'Login',
                      style: const TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget customTextField({required String label, bool isPassword = false}) {
    return TextFormField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        suffixIcon: isPassword
            ? const Icon(Icons.visibility_off, color: Colors.blue)
            : null,
        filled: true,
        fillColor: const Color(0xFF1A1D1F),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.blue, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.orange, width: 2),
        ),
      ),
    );
  }
}
