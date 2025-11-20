import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _signUpState = '';
  String _emailControllerText = '';
  String _passwordControllerText = '';

  Future<void> signUp(String email, String password) async {
  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('User registered successfully!')),
        );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to sign up: $e')),
        );
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),
      body:  Center(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email',
                ),
              ),

              SizedBox(height: 16),
              
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_emailController.text.isEmpty || _emailController.text.contains('@') == false || _passwordController.text.isEmpty || _passwordController.text.length < 8) {
                      _signUpState = 'Email or Password is not valid';
                    }
                    else {
                      _signUpState = 'Sign Up Successful';
                      signUp(_emailController.text, _passwordController.text);
                    }
                    _emailControllerText = _emailController.text;
                    _passwordControllerText = _passwordController.text;
                  });
                },
                child: Text('Sign Up'),
              ),
              SizedBox(height: 16),
              Text(_signUpState),
              SizedBox(height: 16),
              Text(_emailControllerText),
              SizedBox(height: 16),
              Text(_passwordControllerText),
            ],
          ),
        ),
      ),
      
    );
  }
}