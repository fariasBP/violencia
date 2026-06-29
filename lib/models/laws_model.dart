class LawsModel {
  late String title;
  late String subtitle;
  late List<Map> body;

  LawsModel.mapToModel(Map<dynamic, dynamic> data) {
    title = data['title'];
    subtitle = data['subtitle'];
    body = data['body'];
  }
  static List<LawsModel> fromList(List<dynamic> list) {
    List<LawsModel> l = [];
    l = list.map((e) => LawsModel.mapToModel(e)).toList();
    return l;
  }
}

class BodyModels {
  late String type;
  late String text;

  BodyModels.mapToModel(Map<dynamic, dynamic> data) {
    type = data['type'];
    text = data['text'];
  }
  static List<BodyModels> fromList(List<dynamic> list) {
    List<BodyModels> l = [];
    l = list.map((e) => BodyModels.mapToModel(e)).toList();
    return l;
  }
}
