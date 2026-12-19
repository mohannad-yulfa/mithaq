import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/mithaq_panel.dart';
import '../../../../core/widgets/mithaq_top_bar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../controllers/evaluation_controller.dart';

class ReviewsQueuePage extends StatelessWidget {
  const ReviewsQueuePage({super.key});

  @override
  Widget build(BuildContext context) {
    final evalCtrl = Get.find<EvaluationController>();

    return Scaffold(
      appBar: MithaqTopBar(title: Text('reviews_title'.tr)),
      body: Obx(() {
        if (evalCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        if (evalCtrl.assignedReviews.isEmpty) {
          return EmptyStateWidget(
            icon: Icons.fact_check_outlined,
            title: 'no_results'.tr,
          );
        }

        return RefreshIndicator(
          onRefresh: evalCtrl.loadReviews,
          child: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              MithaqPanel(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        color: AppColors.rail(context),
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(7)),
                      ),
                      child: Row(
                        children: [
                          Text('col_document'.tr,
                              style: Theme.of(context).textTheme.labelSmall),
                          const Spacer(),
                          Text('col_status'.tr,
                              style: Theme.of(context).textTheme.labelSmall),
                        ],
                      ),
                    ),
                    const Divider(),
                    for (int i = 0;
                        i < evalCtrl.assignedReviews.length;
                        i++) ...[
                      if (i > 0) const Divider(),
                      InkWell(
                        onTap: () => Get.toNamed(
                          AppRoutes.reviewSubmission,
                          arguments: evalCtrl.assignedReviews[i].id,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${evalCtrl.assignedReviews[i].code} • ${evalCtrl.assignedReviews[i].versionNumber}',
                                    style: AppTheme.mono(context, fontSize: 11),
                                  ),
                                  const Spacer(),
                                  StatusBadge(
                                      status:
                                          evalCtrl.assignedReviews[i].status),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(evalCtrl.assignedReviews[i].title,
                                  style:
                                      Theme.of(context).textTheme.titleSmall),
                              const SizedBox(height: 3),
                              Text(
                                '${evalCtrl.assignedReviews[i].submittedBy}  ·  ${evalCtrl.assignedReviews[i].unitName}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(evalCtrl.assignedReviews[i].submittedAt,
                                      style: AppTheme.mono(context,
                                          fontSize: 10.5)),
                                  const Spacer(),
                                  // Compact #7C3AED action pill matching Compliance Queue's 65x28 Review button
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Text(
                                      'review_action'.tr,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
