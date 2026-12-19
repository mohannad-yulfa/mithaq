import 'package:get/get.dart';
import '../../domain/entities/archive_item_entity.dart';
import '../../domain/usecases/get_archive_items_usecase.dart';

class ArchiveController extends GetxController {
  final GetArchiveItemsUseCase getArchiveItemsUseCase;
  ArchiveController(this.getArchiveItemsUseCase);

  final RxBool isLoading = false.obs;
  final RxList<ArchiveItemEntity> items = <ArchiveItemEntity>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedUnit = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadArchive();
  }

  Future<void> loadArchive() async {
    isLoading.value = true;
    final res = await getArchiveItemsUseCase();
    res.fold((_) {}, items.assignAll);
    isLoading.value = false;
  }

  List<String> get availableUnits => items.map((e) => e.unitName).toSet().toList();

  List<ArchiveItemEntity> get filteredItems => items.where((item) {
        final matchUnit =
            selectedUnit.value.isEmpty || item.unitName == selectedUnit.value;
        final q = searchQuery.value.trim().toLowerCase();
        final matchQ = q.isEmpty ||
            item.title.toLowerCase().contains(q) ||
            item.code.toLowerCase().contains(q) ||
            item.unitName.toLowerCase().contains(q);
        return matchUnit && matchQ;
      }).toList();
}
