import 'package:flutter/material.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  String authTab = "login";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 32, 0, 32),
                child: Image.asset("assets/img/icons/LOGO.png", width: 120),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              if (authTab == "signup") {
                                setState(() {
                                  authTab = "login";
                                });
                              }
                            },
                            child: Text(
                              "login".toUpperCase(),
                              style: TextStyle(
                                color: authTab == "signup"
                                    ? Theme.of(context).colorScheme.onPrimary
                                          .withValues(alpha: 0.5)
                                    : Theme.of(context).colorScheme.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (authTab == "login") {
                                setState(() {
                                  authTab = "signup";
                                });
                              }
                            },
                            child: Text(
                              "sign up".toUpperCase(),
                              style: TextStyle(
                                color: authTab == "login"
                                    ? Theme.of(context).colorScheme.onPrimary
                                          .withValues(alpha: 0.5)
                                    : Theme.of(context).colorScheme.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: authTab == "login"
                                ? SingleChildScrollView(child: _Login())
                                : SingleChildScrollView(child: _Signup()),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Login extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Welcome back", style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: 16),
        Text(
          "Sign in with your account",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 22),
        TextField(
          decoration: InputDecoration(
            label: Text(
              "Username",
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(fontSize: 16),
            ),
          ),
        ),
        SizedBox(height: 15),
        PasswordTextField(),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ButtonStyle(
            minimumSize: WidgetStatePropertyAll(
              Size(MediaQuery.of(context).size.width, 65),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          child: Text("LOGIN"),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Forgot your password"),
            TextButton(onPressed: () {}, child: Text("Reset here")),
          ],
        ),
        SizedBox(height: 26),
        Center(
          child: Text("OR SIGN IN WITH", style: TextStyle(letterSpacing: 2)),
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/img/icons/Google.png", width: 30),
            SizedBox(width: 20),
            Image.asset("assets/img/icons/Facebook.png", width: 30),
            SizedBox(width: 20),
            Image.asset("assets/img/icons/Twitter.png", width: 30),
          ],
        ),
      ],
    );
  }
}

class _Signup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Welcome back", style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: 16),
        Text(
          "Sign up with your account",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 22),
        TextField(
          decoration: InputDecoration(
            label: Text(
              "Username",
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(fontSize: 16),
            ),
          ),
        ),
        SizedBox(height: 22),
        TextField(
          decoration: InputDecoration(
            label: Text(
              "PhoneNumber",
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(fontSize: 16),
            ),
            
          ),
        ),
        SizedBox(height: 15),
        PasswordTextField(),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ButtonStyle(
            minimumSize: WidgetStatePropertyAll(
              Size(MediaQuery.of(context).size.width, 65),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          child: Text("SIGNUP"),
        ),

        SizedBox(height: 26),
        Center(
          child: Text("OR SIGN IN WITH", style: TextStyle(letterSpacing: 2)),
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/img/icons/Google.png", width: 30),
            SizedBox(width: 20),
            Image.asset("assets/img/icons/Facebook.png", width: 30),
            SizedBox(width: 20),
            Image.asset("assets/img/icons/Twitter.png", width: 30),
          ],
        ),
      ],
    );
  }
}

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({super.key});

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool obsecure = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      enableSuggestions: false,
      autocorrect: false,
      obscureText: obsecure,
      decoration: InputDecoration(
        label: Text(
          "Password",
          style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 16),
        ),
        suffixIcon: Container(
          padding: EdgeInsets.only(top: 22),
          child: TextButton(
            onPressed: () {
              setState(() {
                obsecure = !obsecure;
              });
            },
            child: obsecure == false ? Text("hide") : Text("show"),
          ),
        ),
      ),
    );
  }
}
