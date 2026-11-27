import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/app_button.dart';

const int lastDigit = 0;
const String nama = 'Rafdi Muliawan';
const String nim = '20240801160';
const String prodi = 'Teknik Informatika';
const String deskripsi =
    'Mahasiswa Teknik Informatika Universitas Esa Unggul yang tertarik pada pengembangan aplikasi mobile.';
const String githubUrl = 'https://github.com/liawaan';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile Card',
      theme: AppTheme.theme,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    const d = lastDigit;
    const double cardPadding = 16.0 + d;
    const double cardRadius = 8.0 + d;
    const double buttonHeight = 40.0 + d;
    const double buttonRadius = 4.0 + d;
    const double avatarSize = 40.0 + 2 * d; // diameter
    const double nameNimGap = 8.0 + d;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(cardRadius),
            ),
            child: Padding(
              padding: const EdgeInsets.all(cardPadding),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: avatarSize,
                    height: avatarSize,
                    child: const FittedBox(child: Icon(Icons.account_circle)),
                  ),
                  const SizedBox(height: 16),
                  const Text(nama, textAlign: TextAlign.center),
                  const SizedBox(height: nameNimGap),
                  const Text(nim),
                  const SizedBox(height: 8),
                  const Text(prodi),
                  const SizedBox(height: 16),
                  const Text(deskripsi, textAlign: TextAlign.center),
                  const SizedBox(height: 24),
                  const AppButton(
                    label: 'Kunjungi GitHub Saya',
                    icon: Icons.code,
                    url: githubUrl,
                    height: buttonHeight,
                    borderRadius: buttonRadius,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}