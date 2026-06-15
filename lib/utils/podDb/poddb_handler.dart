import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'objectbox.g.dart';

class PodDb {
  late final Store store;
  late final Box<Docket> docketBox;

  PodDb._create(this.store) {
    docketBox = Box<Docket>(store);
  }

  static Future<PodDb> create() async {
    final dir = await getApplicationDocumentsDirectory();
    final store = openStore(directory: p.join(dir.path, 'objectbox'));
    return PodDb._create(store);
  }

  void insertDocket(Docket person) {
    docketBox.put(person);
  }

  List<Docket> getAllDocket() {
    return docketBox.getAll();
  }

  Docket? getObjectByDockNo(String dockNo) {
    final query = docketBox.query(Person_.dockNo.equals(dockNo)).build();
    final result = query.findFirst();
    query.close();
    return result;
  }

  void deleteDocket(int id) {
    docketBox.remove(id);
  }

  void updateDocket(Docket person) {
    docketBox.put(person);
  }

  void clearAll() {
    docketBox.removeAll();
  }
}

@Entity()
class Docket {
  @Id()
  int id = 0;

  @Unique()
  String dockNo;
  String dockDt;
  String tripSheetNo;
  List<String> podImagePaths;
  String status;
  String buttonName;
  int apiStatusIndex;

  Docket({
    required this.dockNo,
    required this.dockDt,
    required this.tripSheetNo,
    required this.podImagePaths,
    required this.status,
    required this.buttonName,
    required this.apiStatusIndex,
  });
}
