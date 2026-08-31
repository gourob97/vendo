import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../cubit/forgot_password_cubit.dart';

/// Password reset (feature 1.4) — form, then "Check your inbox".
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key, this.initialEmail = ''});

  final String initialEmail;

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<ForgotPasswordCubit>().send(email: _emailController.text);
  }

  void _backToLogin() {
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(error: (_) => true, orElse: () => false),
      listener: (context, state) {
        state.whenOrNull(
          error: (failure) =>
              AppSnackBar.error(context, message: failure.message),
        );
      },
      builder: (context, state) {
        final submitting = state.maybeWhen(
          submitting: () => true,
          orElse: () => false,
        );
        final maskedEmail = state.maybeWhen(
          sent: (email) => email,
          orElse: () => null,
        );
        final sent = maskedEmail != null;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: submitting ? null : _backToLogin,
            ),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final innerWidth =
                    constraints.maxWidth - AppSpacing.marginMobile * 2;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.marginMobile),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                      minWidth: innerWidth,
                      maxWidth: innerWidth,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (sent)
                          _SuccessCard(
                            maskedEmail: maskedEmail,
                            onBackToSignIn: _backToLogin,
                          )
                        else
                          _ResetFormCard(
                            emailController: _emailController,
                            submitting: submitting,
                            onSubmit: _submit,
                            onBackToSignIn: submitting ? null : _backToLogin,
                          ),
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

class _ResetFormCard extends StatelessWidget {
  const _ResetFormCard({
    required this.emailController,
    required this.submitting,
    required this.onSubmit,
    required this.onBackToSignIn,
  });

  final TextEditingController emailController;
  final bool submitting;
  final VoidCallback onSubmit;
  final VoidCallback? onBackToSignIn;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        const _HeroIcon(icon: Icons.mail_lock_outlined),
        const SizedBox(height: AppSpacing.stackMd),
        Text(
          'Reset your password',
          style: textTheme.headlineMedium?.copyWith(color: colors.primary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Text(
          "Enter your email and we'll send you a reset link.",
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackLg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.stackLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: emailController,
                  enabled: !submitting,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.email],
                  onSubmitted: (_) => onSubmit(),
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    hintText: 'name@example.com',
                    prefixIcon: Icon(Icons.mail_outline),
                  ),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                AppPrimaryButton(
                  label: 'Send Reset Link',
                  isLoading: submitting,
                  onPressed: submitting ? null : onSubmit,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.stackLg),
        AppTextActionButton(
          label: 'Back to Sign In',
          onPressed: onBackToSignIn,
        ),
      ],
    );
  }
}

class _SuccessCard extends StatelessWidget {
  const _SuccessCard({
    required this.maskedEmail,
    required this.onBackToSignIn,
  });

  final String maskedEmail;
  final VoidCallback onBackToSignIn;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        const _HeroIcon(
          icon: Icons.check_circle_outline,
          color: AppColors.statusDeliveredFg,
        ),
        const SizedBox(height: AppSpacing.stackMd),
        Text(
          'Check your inbox',
          style: textTheme.headlineMedium?.copyWith(color: colors.primary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Text(
          'We sent a reset link to $maskedEmail',
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackLg),
        AppPrimaryButton(
          label: 'Back to Sign In',
          onPressed: onBackToSignIn,
        ),
      ],
    );
  }
}

class _HeroIcon extends StatelessWidget {
  const _HeroIcon({required this.icon, this.color});

  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final iconColor = color ?? colors.primary;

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
      child: Icon(icon, size: 44, color: iconColor),
    );
  }
}
