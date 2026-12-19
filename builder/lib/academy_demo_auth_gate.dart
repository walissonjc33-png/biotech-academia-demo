import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'academy_demo_dashboard.dart';

const _orange = Color(0xFFFF5428);
const _background = Color(0xFF0D0E11);
const _panel = Color(0xFF17181D);
const _muted = Color(0xFF9A9BA4);

class AcademyDemoAuthGate extends StatefulWidget {
  const AcademyDemoAuthGate({super.key});

  @override
  State<AcademyDemoAuthGate> createState() => _AcademyDemoAuthGateState();
}

class _AcademyDemoAuthGateState extends State<AcademyDemoAuthGate> {
  final _client = Supabase.instance.client;
  bool _showPublicDemo = Uri.base.queryParameters['demo'] == '1';

  Future<bool> _hasNetworkAccess(User user) async {
    final role = user.appMetadata['role'];
    if (role == 'owner' || role == 'admin') return true;

    try {
      final memberships = await _client
          .from('alpha_titan_organization_members')
          .select('organization_id')
          .eq('user_id', user.id)
          .eq('role', 'org_admin')
          .eq('status', 'active')
          .limit(1);
      return memberships.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _signOut() async {
    await _client.auth.signOut();
    if (mounted) setState(() => _showPublicDemo = false);
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<AuthState>(
    stream: _client.auth.onAuthStateChange,
    builder: (context, snapshot) {
      final session = snapshot.data?.session ?? _client.auth.currentSession;
      if (session == null) {
        if (_showPublicDemo) {
          return AcademyDemoDashboard(
            onSignOut: () => setState(() => _showPublicDemo = false),
          );
        }
        return _NetworkLoginScreen(
          onExploreDemo: () => setState(() => _showPublicDemo = true),
        );
      }

      return FutureBuilder<bool>(
        future: _hasNetworkAccess(session.user),
        builder: (context, access) {
          if (access.connectionState != ConnectionState.done) {
            return const _AuthLoadingScreen();
          }
          if (access.data == true) {
            return AcademyDemoDashboard(onSignOut: _signOut);
          }
          return _AccessDeniedScreen(onSignOut: _signOut);
        },
      );
    },
  );
}

class _NetworkLoginScreen extends StatefulWidget {
  const _NetworkLoginScreen({required this.onExploreDemo});

  final VoidCallback onExploreDemo;

  @override
  State<_NetworkLoginScreen> createState() => _NetworkLoginScreenState();
}

class _NetworkLoginScreenState extends State<_NetworkLoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  bool _hidePassword = true;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: _email.text.trim(),
        password: _password.text,
      );
    } on AuthException {
      setState(() => _error = 'E-mail ou senha inválidos.');
    } catch (_) {
      setState(
        () => _error = 'Não foi possível entrar. Verifique sua conexão.',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: _panel,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFF303138)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            'assets/branding/biotech_academia_logo.jpg',
                            width: 92,
                            height: 92,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Acesso à rede',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Entre com sua conta Alpha Titan autorizada como proprietário ou administrador da academia.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: _muted, height: 1.45),
                      ),
                      const SizedBox(height: 22),
                      TextField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.username],
                        decoration: const InputDecoration(
                          labelText: 'E-mail',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _password,
                        obscureText: _hidePassword,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        onSubmitted: (_) => _signIn(),
                        decoration: InputDecoration(
                          labelText: 'Senha',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            tooltip: _hidePassword
                                ? 'Mostrar senha'
                                : 'Ocultar senha',
                            onPressed: () =>
                                setState(() => _hidePassword = !_hidePassword),
                            icon: Icon(
                              _hidePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _error!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: _busy ? null : _signIn,
                        icon: _busy
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.login),
                        label: Text(
                          _busy ? 'Verificando acesso…' : 'Entrar na rede',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: _orange,
                          foregroundColor: const Color(0xFF1A100D),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: widget.onExploreDemo,
                        icon: const Icon(Icons.visibility_outlined),
                        label: const Text('Explorar demonstração'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _orange,
                          side: const BorderSide(color: _orange),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'A demonstração é aberta e usa somente dados fictícios. Para administrar dados reais, entre com uma conta autorizada pelo Supabase. Cadastro público desativado.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _muted,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthLoadingScreen extends StatelessWidget {
  const _AuthLoadingScreen();

  @override
  Widget build(BuildContext context) => const Scaffold(
    backgroundColor: _background,
    body: Center(child: CircularProgressIndicator(color: _orange)),
  );
}

class _AccessDeniedScreen extends StatelessWidget {
  const _AccessDeniedScreen({required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _background,
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.gpp_bad_outlined, size: 54, color: _orange),
              const SizedBox(height: 14),
              const Text(
                'Acesso não autorizado',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const Text(
                'Esta conta não tem papel de proprietário, administrador global ou administrador ativo de academia.',
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, height: 1.45),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onSignOut,
                icon: const Icon(Icons.logout),
                label: const Text('Sair e trocar de conta'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
