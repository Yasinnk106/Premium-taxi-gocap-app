import 'package:flutter/material.dart';
import 'package:taxi_service/shared/widgets/app_backdrop.dart';
import 'package:taxi_service/shared/widgets/brand_logo.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackdrop(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BrandLogo(compact: true),
                const SizedBox(height: 24),
                LuxuryPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Executive account',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'This placeholder profile remains in the project, but the active experience now focuses on the Kochi taxi booking flow.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
