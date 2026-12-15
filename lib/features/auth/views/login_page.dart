import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/features/auth/presentation/widgets/adaptative_layout.dart';
import 'package:fieldgrid_mobile/features/home/data/models/user_model.dart';
import 'package:fieldgrid_mobile/features/auth/presentation/viewmodels/login_viewmodel.dart';
import 'package:go_router/go_router.dart';
import 'package:field_ds/field_ds.dart';

final obscurePasswordProvider = StateProvider<bool>((ref) => true);

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<UserModel?>>(loginViewModelProvider, (
      previous,
      next,
    ) {
      next.whenOrNull(
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString().replaceAll('Exception: ', '')),
              backgroundColor: context.fieldColors.borderError,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        data: (user) {
          if (user != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Bem-vindo!'),
                backgroundColor: context.fieldColors.borderSuccess,
              ),
            );
            context.go('/home');
          }
        },
      );
    });

    return Scaffold(
      backgroundColor: context.fieldColors.pageSurface,
      body: AdaptativeLayout(
        mobile: const Center(child: _LoginFormWidget()),
        tablet: const Center(child: _LoginFormWidget()),
        desktop: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                color: context.fieldColors.primaryAction,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FieldIconsSvg.fieldLogo(
                        color: Colors.white,
                        size: FieldSizes.size7xl,
                      ),
                      const SizedBox(height: FieldSpacings.spacingXl),
                      FieldText.headlineLg(
                        text: 'FieldGrid Mobile',
                        context: context,
                        color: Colors.white,
                      ),
                      const SizedBox(height: FieldSpacings.spacingXs),
                      FieldText.bodyRegularMd(
                        text: 'Gestão Inteligente de Ativos e Redes de Campo',
                        context: context,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Expanded(flex: 1, child: Center(child: _LoginFormWidget())),
          ],
        ),
      ),
    );
  }
}

class _LoginFormWidget extends ConsumerStatefulWidget {
  const _LoginFormWidget();

  @override
  ConsumerState<_LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends ConsumerState<_LoginFormWidget> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    final username = _usernameController.text.trim();
    final senha = _senhaController.text.trim();

    dev.log(
      'Botão pressionado. Equipe: "$username", Senha tem ${senha.length} caracteres',
      name: 'UI_LOGIN',
    );
    if (username.isEmpty || senha.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Por favor, preencha a informação da equipe e a senha.',
          ),
        ),
      );
      return;
    }
    ref
        .read(loginViewModelProvider.notifier)
        .login(username: username, password: senha);
  }

  @override
  Widget build(BuildContext context) {
    final obscurePassword = ref.watch(obscurePasswordProvider);
    final loginState = ref.watch(loginViewModelProvider);
    final isLoading = loginState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        vertical: FieldSpacings.spacingXl,
        horizontal: FieldSpacings.spacing6xl,
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 672),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FieldIconsSvg.fieldLogo(
                  color: context.fieldColors.primaryAction,
                  size: FieldSizes.size3xl,
                ),
                const SizedBox(width: FieldSpacings.spacingSm),
                FieldText.headlineLg(
                  text: 'FieldGrid Mobile',
                  context: context,
                  color: context.fieldColors.textPrimary,
                ),
              ],
            ),
            const SizedBox(height: FieldSpacings.spacingMd),
            FieldText.headlineLg(
              text: 'Login',
              context: context,
              color: context.fieldColors.textPrimary,
            ),
            const SizedBox(height: FieldSpacings.spacingLg),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldText.bodyBoldMd(
                  text: 'Equipe',
                  context: context,
                  color: context.fieldColors.textPrimary,
                ),
                const SizedBox(height: FieldSpacings.spacingXs),
                TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    hintText: 'Digite o código da sua equipe',
                    filled: true,
                    hintStyle: TextStyle(
                      color: context.fieldColors.textTertiary,
                    ),
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: FieldSpacings.spacingSm,
                      vertical: FieldSpacings.spacingSm,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        FieldBorderRadius.borderRadius2xs,
                      ),
                      borderSide: BorderSide(
                        color: context.fieldColors.borderNeutral,
                        width: FieldSpacings.spacing3xs,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: FieldSpacings.spacingMd),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldText.bodyBoldMd(
                  text: 'Senha',
                  context: context,
                  color: context.fieldColors.textPrimary,
                ),
                const SizedBox(height: FieldSpacings.spacingXs),
                TextField(
                  controller: _senhaController,
                  obscureText: obscurePassword,
                  decoration: InputDecoration(
                    hintText: 'Digite a senha da equipe',
                    hintStyle: TextStyle(
                      color: context.fieldColors.textTertiary,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: FieldSpacings.spacingSm,
                      vertical: FieldSpacings.spacingSm,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: context.fieldColors.textTertiary,
                        size: FieldSizes.sizeMd,
                      ),
                      onPressed: () {
                        ref.read(obscurePasswordProvider.notifier).state =
                            !obscurePassword;
                      },
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        FieldBorderRadius.borderRadius2xs,
                      ),
                      borderSide: BorderSide(
                        color: context.fieldColors.borderNeutral,
                        width: FieldSpacings.spacing3xs,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: FieldSpacings.spacingXl),
            ElevatedButton(
              onPressed: isLoading ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                minimumSize: Size.fromHeight(FieldSpacings.spacing4xl),
                backgroundColor: context.fieldColors.primaryAction,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    FieldBorderRadius.borderRadius2xs,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: FieldSpacings.spacingSm,
                  vertical: FieldSpacings.spacingSm,
                ),
                child: isLoading ? FieldSpinner.small() : const Text('Entrar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
