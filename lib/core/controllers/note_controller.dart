import 'dart:io';
import 'dart:typed_data';

import 'package:dual_store/dual_store.dart';
import 'package:knowledge_note/core/controllers/i_controller.dart';
import 'package:knowledge_note/core/controllers/result_t.dart';
import 'package:knowledge_note/core/databases/adapters/note_adapter.dart';
import 'package:knowledge_note/core/databases/adapters/note_img_adapter.dart';
import 'package:knowledge_note/core/models/note.dart';
import 'package:knowledge_note/core/models/note_img.dart';
import 'package:knowledge_note/core/utils/platform_util.dart';
import 'package:knowledge_note/keys.dart';

class NoteControllerLoaded extends IControllerEvent {}

class NoteController extends IController {
  @override
  Future<void> init() async {
    store.registerAdapter(NoteAdapter());
    store.registerAdapter(NoteImgAdapter());

    // store.imageBox.events.all.listen((e) {
    //   print('img: $e');
    // });
  }

  final store = DualStore();
  DuBox<Note> get _box => store.getBox<Note>();
  DuBox<NoteImg> get noteImgBox => store.getBox<NoteImg>();
  List<Note> list = [];

  Future<Result<bool, String>> fetchList() async {
    try {
      final path = PlatformUtil.instance.getDBFolder(name: appNoteDBName);

      final res = await store.open(path);
      if (res.isErr) {
        return Err(res.unwrapError());
      }
      list = await _box.getAll();
      onSort();
      addEvent(NoteControllerLoaded());

      return Ok(res.unwrap());
    } catch (e) {
      return Err(e.toString());
    }
  }

  Future<Note?> add(Note note) async {
    final res = await _box.add(
      note,
      contentWriter: TextCompressContentWriter(note.formContent),
    );
    if (res.isOk) {
      list.add(res.unwrap());

      onSort();
      addEvent(NoteControllerLoaded());
      return res.unwrap();
    }
    return null;
  }

  Future<void> update(Note note, int generatedId) async {
    final res = await _box.updateById(
      generatedId,
      value: note,
      contentWriter: TextCompressContentWriter(note.formContent),
    );
    if (res.isOk) {
      final index = list.indexWhere((e) => e.id == note.id);
      if (index == -1) return;
      list[index] = res.unwrap();
      onSort();
      addEvent(NoteControllerLoaded());
    }
  }

  Future<void> delete(Note note) async {
    final res = await _box.deleteById(note.generatedId);
    if (res.isOk) {
      final index = list.indexWhere((e) => e.id == note.id);
      list.removeAt(index);
      addEvent(NoteControllerLoaded());
    }
  }

  void onSort() {
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  // image
  Future<void> addNoteImage(Note note, Uint8List bytes) async {
    await store.imageBox.add(
      .bytes(bytes, name: note.id, ext: 'png', parentId: note.generatedId),
    );
    addEvent(NoteControllerLoaded());
  }

  Future<void> deleteNoteImage(Note note) async {
    final res = await store.imageBox.findOne(
      (e) => e.parentId == note.generatedId,
    );
    if (res == null) return;
    await res.delete();
    addEvent(NoteControllerLoaded());
  }

  Future<void> updateNoteImage(Note note, Uint8List bytes) async {
    final res = await store.imageBox.findOne(
      (e) => e.parentId == note.generatedId,
    );
    if (res == null) return;
    await store.imageBox.updateById(
      res.generatedId,
      file: .bytes(
        bytes,
        name: note.id,
        ext: 'png',
        parentId: note.generatedId,
      ),
    );
    addEvent(NoteControllerLoaded());
  }

  Future<Uint8List?> getNoteImage(Note note) async {
    final res = await store.imageBox.findOne(
      (e) => e.parentId == note.generatedId,
    );
    if (res == null) return null;

    return await res.imageData;
  }

  Future<void> genNoteImage(Note note, File outfile) async {
    if (outfile.existsSync()) {
      return;
    }
    final bytes = await getNoteImage(note);
    if (bytes == null) return;
    await outfile.writeAsBytes(bytes);

    // await Future.delayed(Duration(seconds: 2));
  }
}
