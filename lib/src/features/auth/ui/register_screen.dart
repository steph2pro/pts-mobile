import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/features/auth/logic/auth_provider.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import 'login_screen.dart';

@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isLoading = authProvider.isLoading;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg_login.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        'Créer un compte',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('Nom', style: TextStyle(color: Colors.grey)),
                    TextField(
                      controller: _nomController,
                      decoration: InputDecoration(
                        hintText: 'Ex : Kamga',
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Prénom', style: TextStyle(color: Colors.grey)),
                    TextField(
                      controller: _prenomController,
                      decoration: InputDecoration(
                        hintText: 'Ex : Stéphane',
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Adresse e-mail', style: TextStyle(color: Colors.grey)),
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        hintText: 'exemple@email.com',
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Mot de passe', style: TextStyle(color: Colors.grey)),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: '***********',
                        filled: true,
                        fillColor: Colors.grey[200],
                        suffixIcon: const Icon(Icons.visibility_off),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Confirmer le mot de passe', style: TextStyle(color: Colors.grey)),
                    TextField(
                      controller: _confirmPasswordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: '***********',
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              // await authProvider.register(
                              //   _nomController.text.trim(),
                              //   _prenomController.text.trim(),
                              //   _emailController.text.trim(),
                              //   _passwordController.text.trim(),
                              // );
                              context.router.push(const HomeRouteRoute());
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:context.colorScheme.primary,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'S’inscrire',
                              style: TextStyle(fontSize: 18),
                            ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Vous avez déjà un compte ? ',
                        ),
                        GestureDetector(
                          onTap: () {
                            context.router.push(const LoginRoute());
                          },
                          child:  Text(
                            'Se connecter',
                            style: TextStyle(color:context.colorScheme.primary,),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Center(child: Text('Ou continuer avec')),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/icons/google.png', height: 30),
                        const SizedBox(width: 20),
                        Image.asset('assets/icons/facebook.png', height: 30),
                        const SizedBox(width: 20),
                        Image.asset('assets/icons/apple.png', height: 30),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
