import 'package:dual_store/dual_store.dart';
import 'package:uuid/v4.dart';

enum NoteContentType {
  text,
  markdown;

  static NoteContentType fromVal(String val) {
    return values.firstWhere((e) => e.name == val, orElse: () => .text);
  }
}

class Note extends IDuModel {
  Note({
    required this.id,
    required this.englishName,
    required this.myanmarName,
    required this.description,
    required this.categoryId,
    required this.tags,
    required this.createdAt,
    required this.updatedAt,
    required this.isFavorite,
    this.formContent = '',
    required this.contentType,
  });

  final String id;
  final String englishName;
  final String myanmarName;
  final String description;
  final String categoryId;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFavorite;
  final NoteContentType contentType;
  String formContent;

  factory createEmpty() {
    return .new(
      id: UuidV4().generate(),
      englishName: 'Untitled',
      myanmarName: 'Untitled',
      description: '',
      categoryId: '',
      tags: [],
      createdAt: .now(),
      updatedAt: .now(),
      isFavorite: false,
      contentType: .text,
    );
  }

  Note copyWith({
    String? id,
    String? englishName,
    String? myanmarName,
    String? description,
    String? categoryId,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFavorite,
    NoteContentType? contentType,
  }) {
    return Note(
      id: id ?? this.id,
      englishName: englishName ?? this.englishName,
      myanmarName: myanmarName ?? this.myanmarName,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      contentType: contentType ?? this.contentType,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'englishName': englishName,
      'myanmarName': myanmarName,
      'description': description,
      'categoryId': categoryId,
      'tags': tags,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
      'isFavorite': isFavorite,
      'contentType': contentType.name,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      englishName: json['englishName'],
      myanmarName: json['myanmarName'],
      description: json['description'],
      categoryId: json['categoryId'],
      tags: List<String>.from(json['tags']),
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['createdAt']),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(json['updatedAt']),
      isFavorite: json['isFavorite'],
      contentType: NoteContentType.fromVal(json['contentType']),
    );
  }
}
