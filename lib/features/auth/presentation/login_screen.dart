import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/features/auth/domain/auth_dto.dart';
import 'package:boston_flavio_app/features/auth/presentation/auth_provider.dart';
import 'package:boston_flavio_app/features/home_screen.dart';
import 'package:boston_flavio_app/widgets/button_primary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final email = useTextEditingController();
    final password = useTextEditingController();
    final isMasked = useState(false);

    ref.listen(authProvider, (prev, next) {
      if (next.hasValue && next.requireValue?.id != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      } else if (next.hasError && next.error != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error ${next.error}')));
      }
    });

    final auth = ref.watch(authProvider);

    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              Text(
                'Selamat Datang Kembali',
                style: AppTypography.body1Semibold,
              ),
              SizedBox(height: 5),
              Text(
                'Masuk untuk mulai melihat koleksi curated Boston Flavio Workshop',
                style: AppTypography.body2Regular,
              ),
              SizedBox(height: 5 * 2),
              Text('Email atau nomor HP', style: AppTypography.body2Semibold),
              SizedBox(height: 5),
              TextFormField(
                controller: email,
                enabled: !auth.isLoading,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Email wajib diisi';
                  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  fillColor: AppColors.backgroundGrayLight,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: AppColors.strokePrimary),
                  ),
                  hint: Row(
                    spacing: 10,
                    children: [Icon(Icons.email), Text("nama@email.com")],
                  ),
                ),
              ),

              SizedBox(height: 5 * 2),
              Text('Kata Sandi', style: AppTypography.body2Semibold),
              SizedBox(height: 5),
              TextFormField(
                controller: password,
                enabled: !auth.isLoading,
                obscureText: !isMasked.value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kata sandi wajib diisi';
                  }
                  if (value.length < 8) return 'Kata sandi minimal 8 karakter';
                  return null;
                },
                decoration: InputDecoration(
                  suffixIcon: GestureDetector(
                    onTap: () {
                      isMasked.value = !isMasked.value;
                    },
                    child: isMasked.value
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  ),
                  fillColor: AppColors.backgroundGrayLight,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: AppColors.strokePrimary),
                  ),
                  hint: Row(
                    spacing: 10,
                    children: [Icon(Icons.lock), Text("Masukkan kata sandi")],
                  ),
                ),
              ),

              SizedBox(height: 5 * 3),
              ButtonPrimary(
                label: 'Masuk',
                isLoading: auth.isLoading,
                onTap: auth.isLoading
                    ? null
                    : () {
                        if (formKey.currentState?.validate() ?? false) {
                          ref
                              .read(authProvider.notifier)
                              .login(
                                AuthDto(
                                  email: email.text.trim(),
                                  password: password.text,
                                ),
                              );
                        }
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
