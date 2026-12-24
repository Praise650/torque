import 'package:flutter/material.dart';

import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_icon.dart';

/// First-run welcome. The design's "I already have an account" button is
/// left out: there are no accounts or sync yet.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, this.onAddVehicle});

  final VoidCallback? onAddVehicle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            left: -40,
            top: 90,
            child: Container(
              width: 420,
              height: 420,
              decoration: const BoxDecoration(color: TorqueColors.accent200, shape: BoxShape.circle),
            ),
          ),
          Positioned(
            left: 210,
            top: 360,
            child: Container(
              width: 220,
              height: 220,
              decoration: const BoxDecoration(color: TorqueColors.accent2_300, shape: BoxShape.circle),
            ),
          ),
          SafeArea(
            // Scrolls on short screens or large text instead of overflowing.
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        const SizedBox(height: 28),
                        Container(
                          height: 300,
                          margin: const EdgeInsets.symmetric(horizontal: 28),
                          decoration: const BoxDecoration(
                            color: TorqueColors.neutral200,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(TorqueRadius.pill),
                              bottom: Radius.circular(40),
                            ),
                          ),
                          child: const Center(
                            child: TorqueIcon(
                              TorqueIcons.wrench,
                              size: 48,
                              color: TorqueColors.neutral600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Semantics(
                                header: true,
                                child: Text(
                                  'Every interval. Every part. Logged.',
                                  style: TorqueText.heading(38).copyWith(height: 1.05),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Track service by distance and time, see recalls for your model, and keep your parts shelf in sync.',
                                style: TorqueText.body(15, color: TorqueColors.neutral800, height: 1.4),
                              ),
                              const SizedBox(height: 20),
                              TorqueButton(
                                label: 'Add your first vehicle',
                                height: 54,
                                fontSize: 17,
                                expand: true,
                                onPressed: onAddVehicle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
