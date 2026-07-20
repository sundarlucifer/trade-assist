import 'package:flutter/material.dart';

class InputField extends StatefulWidget {
  InputField({
    super.key,
    this.onChanged,
    this.focusNode,
    this.value = '',
    this.controller,
    this.error = false,
    this.hintText = '',
    this.leadingSymbol,
    this.secret = false,
    this.trailingSymbol,
    this.textInputAction,
    TextInputType? keyboardType,
    required this.title,
  }) : keyboardType = keyboardType ?? .numberWithOptions(decimal: true);

  final bool error, secret;
  final FocusNode? focusNode;
  final TextInputType keyboardType;
  final String title, hintText, value;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final TextEditingController? controller;
  final IconData? leadingSymbol, trailingSymbol;

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  late TextEditingController _controller;
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = true;
    _controller =
        widget.controller ?? TextEditingController(text: widget.value);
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
    if (widget.controller == null) _controller.dispose();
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
            ),
          ),
          child: Row(
            children: [
              if (widget.leadingSymbol != null) ...[
                Padding(
                  padding: .all(11.25),
                  child: Icon(
                    widget.leadingSymbol!,
                    size: 13,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Container(width: 1, height: 43, color: colors.outline),
              ],
              Expanded(
                child: TextField(
                  style: inputStyle,
                  controller: _controller,
                  textAlignVertical: .center,
                  onChanged: widget.onChanged,
                  focusNode: widget.focusNode,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  obscureText: widget.secret ? _obscureText : false,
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
                ),
              ),
              if (widget.secret) ...[
                Container(width: 1, height: 43, color: colors.outline),
                InkWell(
                  onTap: () => setState(() => _obscureText = !_obscureText),
                  child: Padding(
                    padding: .all(11.25),
                    child: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 13,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
              if (!widget.secret && widget.trailingSymbol != null) ...[
                Container(width: 1, height: 43, color: colors.outline),
                Padding(
                  padding: .all(11.25),
                  child: Icon(
                    widget.trailingSymbol!,
                    size: 13,
                    color: colors.onSurfaceVariant,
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
