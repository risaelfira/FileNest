class FileModel {
final int? id;
final String path;


FileModel({this.id, required this.path});


Map<String, dynamic> toMap() => {
"id": id,
"path": path,
};


factory FileModel.fromMap(Map<String, dynamic> map) => FileModel(
id: map["id"],
path: map["path"],
);
}