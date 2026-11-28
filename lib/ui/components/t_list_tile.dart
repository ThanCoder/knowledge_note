import 'package:material_ui/material_ui.dart';

import '../build_context_x.dart';

part 't_list_tile_props.dart';

class TListTile extends StatefulWidget {
  const new({
    super.key,
    required this.title,
    this.props = const .new(),
    this.subtitle,
    this.onTap,
  });
  final Widget title;
  final TListTileProps props;
  final Widget? subtitle;
  final VoidCallback? onTap;

  @override
  State<TListTile> createState() => _TListTileState();

  static TListTile colorSchemeStyle(
    BuildContext context, {
    required Widget title,
    TListTileProps props = const .new(),
    Widget? subtitle,
    VoidCallback? onTap,
  }) {
    return TListTile(
      title: title,
      props: props.copyWith(
        tileColor: context.colorScheme.surfaceContainer,
        shape: RoundedRectangleBorder(borderRadius: .circular(14)),
      ),
      subtitle: subtitle,
      onTap: onTap,
    );
  }

  static TListTile colorSchemeErrorStyle(
    BuildContext context, {
    required Widget title,
    TListTileProps props = const .new(),
    Widget? subtitle,
    VoidCallback? onTap,
  }) {
    return TListTile(
      title: title,
      props: props.copyWith(
        tileColor: context.colorScheme.errorContainer,
        shape: RoundedRectangleBorder(borderRadius: .circular(14)),
      ),
      subtitle: subtitle,
      onTap: onTap,
    );
  }
}

class _TListTileState extends State<TListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: widget.title,
      subtitle: widget.subtitle,
      onTap: widget.onTap,
      leading: widget.props.leading,
      trailing: widget.props.trailing,
      onFocusChange: widget.props.onFocusChange,
      onLongPress: widget.props.onLongPress,
      tileColor: widget.props.tileColor,
      shape: widget.props.shape,
      isThreeLine: widget.props.isThreeLine,
      dense: widget.props.dense,
      visualDensity: widget.props.visualDensity,
      style: widget.props.style,
      selectedColor: widget.props.selectedColor,
      iconColor: widget.props.iconColor,
      textColor: widget.props.textColor,
      titleTextStyle: widget.props.titleTextStyle,
      subtitleTextStyle: widget.props.subtitleTextStyle,
      leadingAndTrailingTextStyle: widget.props.leadingAndTrailingTextStyle,
      contentPadding: widget.props.contentPadding,
      enabled: widget.props.enabled,
      mouseCursor: widget.props.mouseCursor,
      selected: widget.props.selected,
      focusColor: widget.props.focusColor,
      hoverColor: widget.props.hoverColor,
      splashColor: widget.props.splashColor,
      focusNode: widget.props.focusNode,
      autofocus: widget.props.autofocus,
      selectedTileColor: widget.props.selectedTileColor,
      enableFeedback: widget.props.enableFeedback,
      horizontalTitleGap: widget.props.horizontalTitleGap,
      minVerticalPadding: widget.props.minVerticalPadding,
      minLeadingWidth: widget.props.minLeadingWidth,
      minTileHeight: widget.props.minTileHeight,
      titleAlignment: widget.props.titleAlignment,
      internalAddSemanticForOnTap: widget.props.internalAddSemanticForOnTap,
      statesController: widget.props.statesController,
    );
  }
}
