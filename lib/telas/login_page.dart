import 'package:flutter/material.dart';
import '../dados.dart';

// ENTREGA 2 - Tela de login
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controllers guardam o texto digitado nos campos
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  bool _ocultarSenha = true;

  @override
  void dispose() {
    _emailController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  void _entrar() {
    // Sem backend: só verifica se os campos foram preenchidos
    if (_emailController.text.isEmpty || _senhaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha o e-mail e a senha.')),
      );
      return;
    }
    // Troca a tela de login pela Home (não volta com o botão "voltar")
    Navigator.pushReplacementNamed(context, '/home');
  }

  // Estilo padrão dos campos de texto
  InputDecoration _decoracao(String dica, IconData icone) {
    return InputDecoration(
      hintText: dica,
      prefixIcon: Icon(icone),
      filled: true,
      fillColor: Colors.grey.shade100,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: corPrincipal, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),

              // ----- Marca -----
              Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: corPrincipal,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(Icons.delivery_dining, color: Colors.white, size: 54),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  nomeApp,
                  style: TextStyle(color: corPrincipal, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),

              // ----- Título -----
              const Center(
                child: Text('Entrar', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text('Acesse sua conta para continuar.', style: TextStyle(color: Colors.grey)),
              ),
              const SizedBox(height: 32),

              // ----- E-mail -----
              const Text('E-mail', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _decoracao('Digite seu e-mail', Icons.email_outlined),
              ),
              const SizedBox(height: 16),

              // ----- Senha -----
              const Text('Senha', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: _senhaController,
                obscureText: _ocultarSenha,
                decoration: _decoracao('Digite sua senha', Icons.lock_outline).copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(_ocultarSenha ? Icons.visibility_off : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        _ocultarSenha = !_ocultarSenha;
                      });
                    },
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Esqueci minha senha'),
                ),
              ),
              const SizedBox(height: 8),

              // ----- Botão Entrar -----
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _entrar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: corPrincipal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Entrar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),

              // ----- Divisor "ou" -----
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('ou', style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 20),

              // ----- Botão Google -----
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                  icon: const Text('G',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
                  label: const Text('Continuar com Google', style: TextStyle(color: Colors.black87)),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ----- Criar conta -----
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Não tem uma conta?'),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Criar conta', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
