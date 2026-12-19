import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../archive/data/datasources/archive_remote_datasource.dart';
import '../../../archive/data/repositories/archive_repository_impl.dart';
import '../../../archive/domain/repositories/archive_repository.dart';
import '../../../archive/domain/usecases/get_archive_items_usecase.dart';
import '../../../archive/presentation/controllers/archive_controller.dart';
import '../../../documents/data/datasources/document_remote_datasource.dart';
import '../../../documents/data/repositories/document_repository_impl.dart';
import '../../../documents/domain/repositories/document_repository.dart';
import '../../../documents/domain/usecases/document_usecases.dart';
import '../../../documents/presentation/controllers/document_controller.dart';
import '../../../evaluation/data/datasources/evaluation_remote_datasource.dart';
import '../../../evaluation/data/repositories/evaluation_repository_impl.dart';
import '../../../evaluation/domain/repositories/evaluation_repository.dart';
import '../../../evaluation/domain/usecases/evaluation_usecases.dart';
import '../../../evaluation/presentation/controllers/evaluation_controller.dart';
import '../../../notifications/data/datasources/notification_remote_datasource.dart';
import '../../../notifications/data/repositories/notification_repository_impl.dart';
import '../../../notifications/domain/repositories/notification_repository.dart';
import '../../../notifications/domain/usecases/notification_usecases.dart';
import '../../../notifications/presentation/controllers/notification_controller.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    final apiClient = Get.find<ApiClient>();

    Get.lazyPut(() => HomeController(), fenix: true);

    Get.lazyPut<DocumentRemoteDataSource>(
      () => DocumentRemoteDataSourceImpl(apiClient, useMockMode: true),
      fenix: true,
    );
    Get.lazyPut<DocumentRepository>(
      () => DocumentRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut(
      () => DocumentController(
        getDocumentsUseCase: GetDocumentsUseCase(Get.find()),
        getMyTasksUseCase: GetMyTasksUseCase(Get.find()),
        uploadNewVersionUseCase: UploadNewVersionUseCase(Get.find()),
        submitForReviewUseCase: SubmitForReviewUseCase(Get.find()),
        joinByCodeUseCase: JoinByCodeUseCase(Get.find()),
      ),
      fenix: true,
    );

    Get.lazyPut<EvaluationRemoteDataSource>(
      () => EvaluationRemoteDataSourceImpl(apiClient, useMockMode: true),
      fenix: true,
    );
    Get.lazyPut<EvaluationRepository>(
      () => EvaluationRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut(
      () => EvaluationController(
        getAssignedReviewsUseCase: GetAssignedReviewsUseCase(Get.find()),
        saveReviewProgressUseCase: SaveReviewProgressUseCase(Get.find()),
        submitDecisionUseCase: SubmitEvaluationDecisionUseCase(Get.find()),
        runSemanticSimilarityUseCase: RunSemanticSimilarityUseCase(Get.find()),
        generateSummaryUseCase: GenerateExecutiveSummaryUseCase(Get.find()),
      ),
      fenix: true,
    );

    Get.lazyPut<ArchiveRemoteDataSource>(
      () => ArchiveRemoteDataSourceImpl(),
      fenix: true,
    );
    Get.lazyPut<ArchiveRepository>(
      () => ArchiveRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut(
      () => ArchiveController(GetArchiveItemsUseCase(Get.find())),
      fenix: true,
    );

    Get.lazyPut<NotificationRemoteDataSource>(
      () => NotificationRemoteDataSourceImpl(),
      fenix: true,
    );
    Get.lazyPut<NotificationRepository>(
      () => NotificationRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut(
      () => NotificationController(
        getNotificationsUseCase: GetNotificationsUseCase(Get.find()),
        markReadUseCase: MarkNotificationReadUseCase(Get.find()),
        markAllReadUseCase: MarkAllNotificationsReadUseCase(Get.find()),
      ),
      fenix: true,
    );
  }
}
