import 'package:flutter/material.dart';
import '../styles.dart';
import '../main.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoginFailed = false;

  Future<void> _login(GlobalKey<NavigatorState> navigatorKey) async {
    if ((_emailController.text == 'demo') &&
        (_passwordController.text == 'demo')) {
      navigatorKey.currentState!.push(
        MaterialPageRoute(
          builder: (context) => const HomePage(
              ),
        ),
      );
    } else {
      setState(() {
        _isLoginFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.symmetric(
                vertical:
                    (MediaQuery.of(context).orientation.name == 'portrait')
                        ? 60
                        : 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  './lib/assets/sample_logo.svg', // Replace with your image path
                  height:
                      (MediaQuery.of(context).orientation.name == 'portrait')
                          ? 200
                          : 125,
                  width: 300,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.onSurface,
                    BlendMode.srcIn,
                  ),
                ),
                (MediaQuery.of(context).orientation.name == 'portrait')
                    ? const SizedBox(height: 16)
                    : const SizedBox(),
                Text(
                  'Welcome!', // Replace with your headliner text
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  'Sign in to continue to Sample App', // Replace with your subheadliner text
                  style: Theme.of(context).textTheme.bodySmall!,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                      labelText: 'Email',
                      constraints: BoxConstraints(
                        maxWidth: 350,
                      )),
                  style: Theme.of(context).textTheme.bodySmall!,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    constraints: BoxConstraints(
                      maxWidth: 350,
                    ),
                  ),
                  style: Theme.of(context).textTheme.bodySmall!,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  style: borderButtonStyle(context, false).copyWith(
                    backgroundColor:
                        WidgetStateProperty.all<Color>(Colors.black),
                  ),
                  onPressed: () async {
                    setState(() {
                      _isLoginFailed = false; // Reset the login failed state
                    });
                    await _login(navigatorKey);
                  },
                  child: Text(
                    'Login',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 32),
                if (_isLoginFailed)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 32.0, 16.0, 0.0),
                    child: Text(
                      'Login failed. Improper Request.',
                      style: Theme.of(context).textTheme.labelSmall!,
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
