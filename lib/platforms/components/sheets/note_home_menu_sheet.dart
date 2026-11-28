import 'dart:io';

import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:knowledge_note/ui/components/t_list_tile.dart';
import 'package:knowledge_note/ui/components/t_text.dart';
import 'package:material_ui/material_ui.dart';

import 'package:knowledge_note/core/controllers/note_controller.dart';
import 'package:knowledge_note/ui/index.dart';

class NoteHomeMenuSheetProps {
  final NoteController controller;

  const new({required this.controller});
}

class NoteHomeMenuSheet extends StatefulWidget {
  const new({super.key, required this.props});
  final NoteHomeMenuSheetProps props;

  @override
  State<NoteHomeMenuSheet> createState() => _NoteHomeMenuSheetState();

  static Future<void> show(
    BuildContext context,
    NoteHomeMenuSheetProps props,
  ) async {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => NoteHomeMenuSheet(props: props),
    );
  }
}

class _NoteHomeMenuSheetState extends State<NoteHomeMenuSheet> {
  late final NoteHomeMenuSheetProps props;
  @override
  void initState() {
    props = widget.props;
    super.initState();
  }

  int get _dbSize {
    final f = File(props.controller.store.path);
    if (f.existsSync()) {
      return f.size;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return ScrollableColumn(
      children: [
        if (_dbSize > 0)
          TListTile.colorSchemeStyle(
            context,
            title: TText('Database Size'),
            subtitle: TText('Size: ${_dbSize.fileSizeLabel()}'),
          ),
        if (props.controller.store.state.deletedCount > 0)
          TListTile.colorSchemeStyle(
            context,
            title: TText.heading('Database Compact'),
            subtitle: TText.small(
              'Cleanup Database\nDeleted Count: ${props.controller.store.state.deletedCount}\nDeleted Size: ${props.controller.store.state.deletedSize.toFileSizeLabel()}',
            ),
            props: .new(trailing: Icon(Icons.arrow_forward_ios_outlined)),
            onTap: () async {
              context.pop();
              await widget.props.controller.store.compact();
            },
          ),

        SizedBox(height: 80),
      ],
    );
  }
}
