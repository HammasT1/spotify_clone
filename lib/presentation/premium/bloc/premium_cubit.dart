import 'package:hydrated_bloc/hydrated_bloc.dart';

/// Remembers which plan the user picked (demo only: no payment is taken).
/// State is the plan id, or null when on the free plan.
class PremiumCubit extends HydratedCubit<String?> {
  PremiumCubit() : super(null);

  void choosePlan(String planId) => emit(planId);

  void cancel() => emit(null);

  @override
  String? fromJson(Map<String, dynamic> json) => json['planId'] as String?;

  @override
  Map<String, dynamic>? toJson(String? state) => {'planId': state};
}
