import 'package:flutter/widgets.dart';

part 't_text_props.dart';

class TText extends StatefulWidget {
  const new(this.text, {super.key, this.props = const .new()});
  final String text;
  final TTextProps props;

  @override
  State<TText> createState() => _TTextState();

  factory TText.heading(String text, {TTextProps props = const .new()}) {
    return .new(
      text,
      props: props.copyWith(style: TextStyle(fontSize: 16, fontWeight: .w600)),
    );
  }

  factory TText.small(String text, {TTextProps props = const .new()}) {
    return .new(
      text,
      props: props.copyWith(style: TextStyle(fontSize: 12, fontWeight: .w300)),
    );
  }
}

class _TTextState extends State<TText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: widget.props.style,
      strutStyle: widget.props.strutStyle,
      textAlign: widget.props.textAlign,
      textDirection: widget.props.textDirection,
      locale: widget.props.locale,
      softWrap: widget.props.softWrap,
      overflow: widget.props.overflow,
      textScaler: widget.props.textScaler,
      maxLines: widget.props.maxLines,
      semanticsLabel: widget.props.semanticsLabel,
      semanticsIdentifier: widget.props.semanticsIdentifier,
      textWidthBasis: widget.props.textWidthBasis,
      textHeightBehavior: widget.props.textHeightBehavior,
      hyphens: widget.props.hyphens,
      selectionColor: widget.props.selectionColor,
    );
  }
}
