import 'package:flutter/material.dart';
import 'navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> loginUser() async {
    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    if (email == "demo@soulsync.com" && password == "123456") {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Successful")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const NavigationScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Email or Password")),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> signupUser() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Demo account created successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFEAEFE9);

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // ✅ ONLY ADDED ICON
              const Icon(
                Icons.spa,
                size: 85,
                color: Color(0xFF6D8B74),
              ),

              const Text(
                "SoulSync",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : loginUser,
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Login"),
                ),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: signupUser,
                child: const Text("Create Account"),
              ),

              const SizedBox(height: 20),

              const Text(
                "Demo Credentials",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text("Email: demo@soulsync.com"),
              const Text("Password: 123456"),
            ],
          ),
        ),
      ),
    );
  }
}