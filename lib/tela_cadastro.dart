import 'package:flutter/material.dart';
import 'tela_confirmacao.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final _nomeController = TextEditingController();
  final _idadeController = TextEditingController();
  final _emailController = TextEditingController();

  String? _sexo;
  bool _termosAceitos = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _idadeController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onSubmit() {
    final nome = _nomeController.text.trim();
    final idadeStr = _idadeController.text.trim();
    final email = _emailController.text.trim();

    if (nome.isEmpty) return _showError('Informe o nome.');
    if (idadeStr.isEmpty) return _showError('Informe a idade.');

    try {
      final idade = int.parse(idadeStr);
      if (idade < 18) return _showError('Idade deve ser maior ou igual a 18.');
    } catch (_) {
      return _showError('Idade inválida.');
    }

    if (email.isEmpty || !email.contains('@') || !email.contains('.')) {
      return _showError('E-mail inválido.');
    }

    if (_sexo == null) return _showError('Selecione o sexo.');
    if (!_termosAceitos) return _showError('Aceite os termos para continuar.');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TelaConfirmacao(
          nome: nome,
          idade: int.parse(idadeStr),
          email: email,
          sexo: _sexo!,
          termosAceitos: _termosAceitos,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Usuário')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Preencha os campos abaixo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _nomeController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nome Completo',
                  hintText: 'Digite seu nome',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _idadeController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Idade',
                  hintText: 'Digite sua idade',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  hintText: 'exemplo@dominio.com',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _sexo,
                decoration: const InputDecoration(labelText: 'Sexo'),
                items: const [
                  DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                  DropdownMenuItem(value: 'Feminino', child: Text('Feminino')),
                  DropdownMenuItem(value: 'Outro', child: Text('Outro')),
                ],
                onChanged: (val) => setState(() => _sexo = val),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CheckboxListTile(
                  title: const Text('Aceito os termos de uso'),
                  value: _termosAceitos,
                  onChanged: (val) => setState(() => _termosAceitos = val ?? false),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _onSubmit,
                child: const Text('Cadastrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}