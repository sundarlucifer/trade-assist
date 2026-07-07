import 'package:flutter/material.dart';

class InputField extends StatefulWidget {
  const InputField({
    super.key,
    this.onChanged,
    this.focusNode,
    this.value = '',
    this.error = false,
    this.hintText = '',
    this.leadingSymbol,
    this.trailingSymbol,
    this.textInputAction,
    required this.title,
  });

  final bool error;
  final FocusNode? focusNode;
  final String title, hintText, value;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final String? leadingSymbol, trailingSymbol;

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant InputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && widget.value != _controller.text) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    var inputStyle = TextStyle(
      height: 1.43,
      fontSize: 13.13,
      fontWeight: .w600,
      color: widget.error ? colors.error : colors.onSurface,
    );
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(widget.title, style: TextStyle(fontSize: 10, height: 1.5)),
        const SizedBox(height: 5.63),
        Container(
          height: 43.25,
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: .circular(5.63),
            border: .all(
              color: widget.error ? colors.errorContainer : colors.outline,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              if (widget.leadingSymbol != null) ...[
                Padding(
                  padding: .all(11.25),
                  child: Text(
                    widget.leadingSymbol!,
                    style: TextStyle(fontSize: 11.25, height: 1.33),
                  ),
                ),
                Container(width: 1, height: 43, color: colors.outline),
              ],
              Expanded(
                child: TextField(
                  controller: _controller,
                  onChanged: widget.onChanged,
                  focusNode: widget.focusNode,
                  textAlignVertical: .center,
                  textInputAction: widget.textInputAction,
                  decoration: InputDecoration(
                    isDense: true,
                    border: .none,
                    hintText: widget.hintText,
                    contentPadding: .all(11.25),
                    hintStyle: inputStyle.copyWith(
                      fontWeight: .normal,
                      color: colors.outline,
                    ),
                  ),
                  style: inputStyle,
                  keyboardType: .numberWithOptions(decimal: true),
                ),
              ),
              if (widget.trailingSymbol != null) ...[
                Container(width: 1, height: 43, color: colors.outline),
                Padding(
                  padding: .all(11.25),
                  child: Text(
                    widget.trailingSymbol!,
                    style: TextStyle(fontSize: 11.25, height: 1.33),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
