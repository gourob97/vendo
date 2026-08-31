import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../cubit/login_cubit.dart';

/// Email/password + Google sign-in (features 1.2 / 1.3).
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<LoginCubit>().signIn(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  void _onForgotPassword() {
    context.push(
      AppRoutes.forgotPassword,
      extra: _emailController.text.trim(),
    );
  }

  void _onGoogle() {
    context.read<LoginCubit>().signInWithGoogle();
  }

  void _onSignUp() {
    context.push(AppRoutes.register);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(error: (_) => true, orElse: () => false),
      listener: (context, state) {
        state.whenOrNull(
          error: (failure) =>
              AppSnackBar.error(context, message: failure.message),
        );
      },
      builder: (context, state) {
        final submittingEmail = state.maybeWhen(
          submitting: () => true,
          orElse: () => false,
        );
        final submittingGoogle = state.maybeWhen(
          submittingGoogle: () => true,
          orElse: () => false,
        );
        final submitting = submittingEmail || submittingGoogle;
        return Scaffold(
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.marginMobile),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const _LoginHeader(),
                        const SizedBox(height: AppSpacing.stackLg),
                        _LoginFormCard(
                          emailController: _emailController,
                          passwordController: _passwordController,
                          obscurePassword: _obscurePassword,
                          submitting: submitting,
                          submittingGoogle: submittingGoogle,
                          onToggleObscure: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          onSubmit: _submit,
                          onForgotPassword: _onForgotPassword,
                          onGoogle: _onGoogle,
                        ),
                        const SizedBox(height: AppSpacing.stackLg),
                        _SignUpHint(onSignUp: submitting ? null : _onSignUp),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        const _VendoMark(),
        const SizedBox(height: AppSpacing.stackMd),
        Text(
          'Welcome back',
          style: textTheme.headlineMedium?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Text(
          'Sign in to continue your shopping journey',
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _VendoMark extends StatelessWidget {
  const _VendoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: AppColors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        'V',
        style: Theme.of(context).textTheme.displayMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _LoginFormCard extends StatelessWidget {
  const _LoginFormCard({
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.submitting,
    required this.submittingGoogle,
    required this.onToggleObscure,
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onGoogle,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final bool submitting;
  final bool submittingGoogle;
  final VoidCallback onToggleObscure;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;
  final VoidCallback onGoogle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.stackLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: emailController,
              enabled: !submitting,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'name@example.com',
                prefixIcon: Icon(Icons.mail_outline),
              ),
            ),
            const SizedBox(height: AppSpacing.stackMd),
            TextField(
              controller: passwordController,
              enabled: !submitting,
              obscureText: obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => onSubmit(),
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: onToggleObscure,
                  icon: Icon(
                    obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: AppTextActionButton(
                label: 'Forgot password?',
                onPressed: submitting ? null : onForgotPassword,
              ),
            ),
            const SizedBox(height: AppSpacing.stackSm),
            AppPrimaryButton(
              label: 'Sign In',
              isLoading: submitting && !submittingGoogle,
              onPressed: submitting ? null : onSubmit,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            const _OrDivider(),
            const SizedBox(height: AppSpacing.stackMd),
            OutlinedButton(
              onPressed: submitting ? null : onGoogle,
              child: submittingGoogle
                  ? SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/google_g.svg',
                          width: 20,
                          height: 20,
                        ),
                        const SizedBox(width: AppSpacing.gutterMobile),
                        const Text('Continue with Google'),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelMedium?.copyWith(
          color: colors.outline,
          letterSpacing: 1.2,
        );

    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.stackMd),
          child: Text('OR', style: labelStyle),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class _SignUpHint extends StatelessWidget {
  const _SignUpHint({required this.onSignUp});

  final VoidCallback? onSignUp;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        AppTextActionButton(label: 'Sign Up', onPressed: onSignUp),
      ],
    );
  }
}
