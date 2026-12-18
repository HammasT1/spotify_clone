import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_app/common/helpers/is_dark_mode.dart';
import 'package:spotify_app/core/configs/assets/app_vectors.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';
import 'package:spotify_app/presentation/premium/bloc/premium_cubit.dart';
import 'package:spotify_app/presentation/premium/models/plan.dart';

/// "Try Premium" tab: lists the plans and lets the user pick one.
/// This is a demo: choosing a plan only saves it locally.
class PremiumPage extends StatelessWidget {
  const PremiumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: const Text('Premium', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: BlocBuilder<PremiumCubit, String?>(
        builder: (context, currentPlanId) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              _Header(currentPlanId: currentPlanId),
              const SizedBox(height: 24),
              const Text(
                'Available plans',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              for (final plan in premiumPlans) ...[
                _PlanCard(plan: plan, isCurrent: plan.id == currentPlanId),
                const SizedBox(height: 16),
              ],
              if (currentPlanId != null)
                Center(
                  child: TextButton(
                    onPressed: () => _confirmCancel(context),
                    child: const Text(
                      'Cancel Premium',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              const Text(
                'Demo app: no real payment is taken.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.grey),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmCancel(BuildContext context) async {
    final cubit = context.read<PremiumCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel Premium?'),
        content: const Text('You will go back to the free plan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Keep Premium'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Cancel plan', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed == true) cubit.cancel();
  }
}

class _Header extends StatelessWidget {
  final String? currentPlanId;
  const _Header({required this.currentPlanId});

  @override
  Widget build(BuildContext context) {
    final current = premiumPlans.where((p) => p.id == currentPlanId).firstOrNull;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xff1E7A1A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // White version of the logo so it stands out on the green banner.
          SvgPicture.asset(
            AppVectors.spotifyLogo,
            height: 40,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          const SizedBox(height: 12),
          Text(
            current == null ? 'Try Premium free for 1 month' : 'You\'re on ${current.name}',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            current == null
                ? 'No ads, offline listening and better sound. Cancel anytime.'
                : 'Enjoy ad-free music, downloads and high-quality audio.',
            style: const TextStyle(fontSize: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final Plan plan;
  final bool isCurrent;
  const _PlanCard({required this.plan, required this.isCurrent});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.darkGrey : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCurrent ? plan.color : Colors.transparent,
          width: 2,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 6, color: plan.color),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        plan.name,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: plan.color,
                        ),
                      ),
                    ),
                    if (isCurrent)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: plan.color,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Current plan',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: plan.price,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: ' ${plan.period}'),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(plan.accounts, style: const TextStyle(color: AppColors.grey)),
                const Divider(height: 28),
                for (final feature in plan.features)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_rounded, size: 20, color: plan.color),
                        const SizedBox(width: 10),
                        Expanded(child: Text(feature)),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isCurrent ? Colors.transparent : plan.color,
                      foregroundColor: isCurrent ? plan.color : Colors.white,
                      elevation: 0,
                      side: isCurrent ? BorderSide(color: plan.color) : null,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: isCurrent ? null : () => _choose(context),
                    child: Text(
                      isCurrent ? 'Your plan' : 'Get ${plan.name}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _choose(BuildContext context) async {
    final cubit = context.read<PremiumCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Get ${plan.name}?'),
        content: Text(
          '${plan.price} ${plan.period}, ${plan.accounts.toLowerCase()}.\n\n'
          'This is a demo, so no payment will be taken.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Not now'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Confirm', style: TextStyle(color: plan.color)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      cubit.choosePlan(plan.id);
      messenger.showSnackBar(
        SnackBar(content: Text('You\'re now on Premium ${plan.name}!')),
      );
    }
  }
}
