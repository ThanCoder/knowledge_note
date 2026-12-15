import 'dart:io';

import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:knowledge_note/core/models/note.dart';
import 'package:knowledge_note/ui/index.dart';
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
      final data = snapshot.data ?? '';
      final theme = Theme.of(context);
      final colorScheme = context.colorScheme;

      if (widget.note.contentType == .text) {
        return SelectableText(data, style: theme.textTheme.bodyMedium);
      }

      return MarkdownBody(
        data: data,
        selectable: true,
        styleSheet: MarkdownStyleSheet(
          p: TextStyle(color: colorScheme.onSurface, fontSize: 16, height: 1.6),
          h1: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          h2: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          h3: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          h4: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          h5: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          h6: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          a: TextStyle(
            color: colorScheme.primary,
            decoration: TextDecoration.underline,
          ),
          em: const TextStyle(
            color: Colors.white70,
            fontStyle: FontStyle.italic,
          ),
          strong: TextStyle(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
          del: const TextStyle(
            color: Colors.white54,
            decoration: TextDecoration.lineThrough,
          ),
          code: TextStyle(
            color: colorScheme.tertiary,
            backgroundColor: colorScheme.surfaceContainerHighest,
            fontFamily: 'monospace',
            fontSize: 14,
          ),
          codeblockDecoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          blockquote: TextStyle(
            color: colorScheme.onSurfaceVariant,
            fontStyle: FontStyle.italic,
          ),
          blockquoteDecoration: BoxDecoration(
            color: colorScheme.surfaceContainer,
            border: Border(
              left: BorderSide(color: colorScheme.primary, width: 3),
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          horizontalRuleDecoration: BoxDecoration(
            border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
          ),
          listBullet: TextStyle(color: colorScheme.primary, fontSize: 16),
          tableHead: TextStyle(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
          tableBody: TextStyle(color: colorScheme.onSurface),
          tableBorder: TableBorder.all(color: colorScheme.outlineVariant),
        ),
        onTapLink: (text, href, title) {
          if (href == null) return;

          if (Platform.isAndroid) {
            ThanPkgAndroid.instance.launchHandler.launchUrl(href);
          } else if (Platform.isLinux) {
            ThanPkgLinux.instance.launcher.launchUrl(href);
          }
        },
      );
    },
  );

  // Widget _contentWidget() => FutureBuilder(
  //   future: widget.note.getContentOrNull<String>(),
  //   builder: (context, snapshot) {
  //     final data = snapshot.data;
  //     if (widget.note.contentType == .text) {
  //       return SelectableText(data ?? '');
  //     }
  //     return MarkdownBody(
  //       data: data ?? '',
  //       selectable: true,
  //       onTapLink: (text, href, title) {
  //         if (href == null) return;

  //         ThanPkgLinux.instance.launcher.launchUrl(href);
  //         if (Platform.isAndroid) {
  //           ThanPkgAndroid.instance.launchHandler.launchUrl(href);
  //         }
  //       },
  //     );
  //   },
  // );
}
