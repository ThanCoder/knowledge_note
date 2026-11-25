import 'dart:io';

import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:knowledge_note/core/models/note.dart';
import 'package:material_ui/material_ui.dart';
import 'package:than_pkg_android/than_pkg_android.dart';
import 'package:than_pkg_linux/than_pkg_linux.dart';

class NoteDescHome extends StatefulWidget {
  const new({super.key, required this.note});
  final Note note;

  @override
  State<NoteDescHome> createState() => _NoteDescHomeState();
}

class _NoteDescHomeState extends State<NoteDescHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            snap: true,
            floating: true,
            pinned: false,
            title: Text(
              widget.note.englishName,
              style: TextStyle(fontSize: 14, fontWeight: .w600),
            ),
          ),
          SliverList.list(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: _contentWidget(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _contentWidget() => FutureBuilder(
    future: widget.note.getContentOrNull<String>(),
    builder: (context, snapshot) {
      final data = snapshot.data;
      if (widget.note.contentType == .text) {
        return SelectableText(data ?? '');
      }
      return MarkdownBody(
        data: data ?? '',
        selectable: true,
        onTapLink: (text, href, title) {
          if (href == null) return;

          ThanPkgLinux.getInstance.launcher.launchUrl(href);
          if (Platform.isAndroid) {
            ThanPkgAndroid.getInstance.launchHandler.launchUrl(href);
          }
        },
      );
    },
  );
}
