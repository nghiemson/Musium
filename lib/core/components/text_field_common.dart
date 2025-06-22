import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';

class TextFieldCommon extends StatefulWidget {
  const TextFieldCommon({
    Key? key,
    this.label,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.labelStyle,
    this.fillColor = Colors.white,
    this.clearTextColor = Colors.blueGrey,
    this.obscureText = false,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.hintStyle,
    this.cursorColor,
    this.style,
    this.borderColor = Colors.transparent,
    this.onSubmitted,
    this.focusColor = Colors.white,
    this.maxLines = 1,
    this.height,
    this.keyboardType,
    this.isRequired = false,
    this.autofocus = false,
    this.floatingLabelBehavior,
    this.contentPadding,
    this.inputFormatters,
    this.readOnly = false,
    this.onEditingComplete,
    this.textInputAction,
    this.labelNoFocus = '',
    this.isCollapsed = false,
    this.hasClearText = false,
    this.onClearText,
    this.cursorHeight,
    this.borderRadius,
    this.labelText,
  }) : super(key: key);

  final String? label;
  final String labelNoFocus;
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Color? fillColor;
  final Color? cursorColor;
  final double? cursorHeight;
  final Color borderColor;
  final Color focusColor;
  final Color clearTextColor;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final void Function()? onEditingComplete;
  final void Function()? onTap;
  final void Function()? onClearText;
  final int maxLines;
  final double? height;
  final TextInputType? keyboardType;
  final bool isRequired;
  final bool readOnly;
  final bool obscureText;
  final bool autofocus;
  final bool isCollapsed;
  final bool hasClearText;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final TextInputAction? textInputAction;
  final EdgeInsetsGeometry? contentPadding;
  final List<TextInputFormatter>? inputFormatters;
  final double? borderRadius;
  final String? labelText;

  @override
  State<TextFieldCommon> createState() => _TextFieldCommonState();
}

class _TextFieldCommonState extends State<TextFieldCommon> {
  FocusNode? _focusNode;
  TextEditingController? _textCTL;
  RxBool isActiveRequired = false.obs;
  bool isShowClose = false;
  bool hasListenController = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _textCTL = TextEditingController();
    initListenController();
    (widget.focusNode ?? _focusNode)?.addListener(_handleFocusChanged);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: widget.maxLines > 1 ? null : widget.height,
          constraints: BoxConstraints(
            minHeight: widget.height ?? 56,
          ),
          decoration: BoxDecoration(
            color: widget.fillColor,
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
            border: _renderBorder(isActiveRequired.value),
          ),
          child: TextField(
            focusNode: widget.focusNode ?? _focusNode,
            controller: widget.controller ?? _textCTL,
            obscureText: widget.obscureText,
            obscuringCharacter: '●',
            readOnly: widget.readOnly,
            minLines: 1,
            maxLines: widget.obscureText ? 1 : widget.maxLines,
            cursorRadius: const Radius.circular(100),
            onTap: widget.onTap,
            onSubmitted: widget.onSubmitted,
            onEditingComplete: widget.onEditingComplete,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            textInputAction: widget.textInputAction,
            decoration: InputDecoration(
              label: widget.labelText == null ? RichText(
                text: TextSpan(
                  text: _getLabel(),
                  style: widget.labelStyle ??
                      const TextStyle(),
                  children: [
                    if (widget.isRequired)
                      const TextSpan(
                        text: ' *',
                        style: TextStyle(),
                      ),
                  ],
                ),
              ) : null,
              isCollapsed: widget.isCollapsed,
              prefixIcon: widget.prefixIcon != null
                  ? Container(
                padding: const EdgeInsets.fromLTRB(16, 0, 20, 0),
                child: widget.prefixIcon,
              )
                  : null,
              suffixIcon: _buildSuffixIcon(),
              contentPadding: _getContentPadding(),
              floatingLabelBehavior: widget.floatingLabelBehavior ??
                  (widget.label == null
                      ? FloatingLabelBehavior.never
                      : FloatingLabelBehavior.auto),
              hintText: widget.hintText,
              hintStyle:
              widget.hintStyle ?? const TextStyle(),
              border: InputBorder.none,
              isDense: true,
              labelText: widget.label == null ? widget.labelText : null
            ),
            autofocus: widget.autofocus,
            cursorColor: widget.cursorColor ?? Colors.blueGrey,
            cursorHeight: widget.cursorHeight,
            style: widget.style ?? const TextStyle(),
          ),
        ),
        if (_checkRequired(isActiveRequired.value)) ...[
          const SizedBox(height: 2),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Vui lòng không bỏ trống trường này',
              style: TextStyle(),
            ),
          ),
        ],
      ],
    ));
  }

  void initListenController() {
    (widget.controller ?? _textCTL)?.addListener(() {
      widget.onChanged?.call((widget.controller ?? _textCTL)?.text ?? '');
      if (widget.isRequired &&
          !isActiveRequired.value &&
          ((widget.controller ?? _textCTL)?.text ?? '').isNotEmpty) {
        isActiveRequired.value = true;
      }

      if (isShowClose && (widget.controller ?? _textCTL)!.text.isNotEmpty) {
        return;
      } else {
        if (mounted) {
          setState(() {
            isShowClose = _isShowClose;
          });
        }
      }
    });
  }

  Border _renderBorder(bool isActiveRequired) {
    if (widget.isRequired &&
        isActiveRequired &&
        ((widget.controller ?? _textCTL)?.text ?? '').isEmpty) {
      return Border.all(color: Colors.red, width: 0.2);
    }

    return Border.all(
      color: (widget.focusNode ?? _focusNode)?.hasFocus == true
          ? widget.focusColor
          : widget.borderColor, width: 0.2
    );
  }

  void _handleFocusChanged() {
    if (mounted) {
      if ((widget.focusNode ?? _focusNode)?.hasFocus == false) {
        setState(() {
          isShowClose = false;
        });
      } else if (((widget.controller ?? _textCTL)?.text ?? '').isNotEmpty) {
        setState(() {
          isShowClose = true;
        });
      }
    }
  }

  EdgeInsetsGeometry _getContentPadding() {
    if (widget.contentPadding != null) {
      return widget.contentPadding!;
    }

    return widget.label != null &&
        widget.floatingLabelBehavior != FloatingLabelBehavior.never
        ? const EdgeInsets.symmetric(vertical: 8, horizontal: 16)
        : const EdgeInsets.only(bottom: 16);
  }

  String _getLabel() {
    if ((widget.focusNode ?? _focusNode)?.hasFocus == true ||
        ((widget.controller ?? _textCTL)?.text ?? '').isNotEmpty ||
        widget.labelNoFocus.isEmpty) {
      return widget.label ?? '';
    }

    return widget.labelNoFocus;
  }

  bool _checkRequired(bool isActiveRequired) =>
      widget.isRequired &&
          isActiveRequired &&
          (widget.controller ?? _textCTL)!.text.isEmpty;

  bool get _isShowClose {
    if ((widget.controller ?? _textCTL)!.text.isNotEmpty &&
        (widget.focusNode ?? _focusNode)?.hasFocus == true) {
      return true;
    }

    return false;
  }

  Widget _buildSuffixIcon() {
    if (widget.hasClearText && isShowClose) {
      return CustomGestureDetector(
        onTap: () {
          (widget.controller ?? _textCTL)?.clear();
          widget.onClearText?.call();
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(8, 0, 16, 0),
          child: const Icon(Icons.close),
        ),
      );
    } else if (widget.suffixIcon != null) {
      return Container(
        padding: const EdgeInsets.fromLTRB(8, 0, 16, 0),
        height: 24,
        width: 24,
        child: widget.suffixIcon,
      );
    }

    return const SizedBox.shrink();
  }

  @override
  void dispose() {
    (widget.controller ?? _textCTL)?.removeListener(() {});
    (widget.focusNode ?? _focusNode)?.removeListener(() {});
    _focusNode?.dispose();
    _textCTL?.dispose();

    super.dispose();
  }
}
