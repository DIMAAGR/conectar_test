import 'package:flutter/material.dart';
import 'package:web_app/src/core/theme/app_text_styles.dart';

import '../../../../core/theme/app_colors.dart';

class ConectarTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final double width;
  final String? hintText;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Function(String)? onFieldSubmitted;
  final Function(String?)? onSaved;
  final String? errorText;
  const ConectarTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.width = 432,
    this.onChanged,
    this.validator,
    this.obscureText = false,
    this.onFieldSubmitted,
    this.onSaved,
    this.errorText,
  });

  @override
  State<ConectarTextFormField> createState() => _ConectarTextFormFieldState();
}

class _ConectarTextFormFieldState extends State<ConectarTextFormField> {
  late bool obscure;
  bool isFocused = false;

  @override
  void initState() {
    obscure = widget.obscureText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(widget.hintText ?? '', style: AppTextStyles.button),
          SizedBox(height: 4),
          Row(
            children: [
              Container(
                decoration: widget.obscureText
                    ? BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isFocused ? AppColors.primary : AppColors.lightGrey2,
                            width: 2,
                          ),
                          top: BorderSide(
                            color: isFocused ? AppColors.primary : AppColors.lightGrey2,
                            width: 2,
                          ),
                          left: BorderSide(
                            color: isFocused ? AppColors.primary : AppColors.lightGrey2,
                            width: 2,
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                          topRight: Radius.circular(widget.obscureText ? 0 : 10),
                          bottomRight: Radius.circular(widget.obscureText ? 0 : 10),
                        ),
                      )
                    : null,
                width: widget.width - (widget.obscureText ? 72 : 0),
                child: FocusScope(
                  onFocusChange: (hasFocus) => setState(() => isFocused = hasFocus),
                  child: TextFormField(
                    obscureText: obscure,
                    onChanged: widget.onChanged,
                    validator: widget.validator,
                    onFieldSubmitted: widget.onFieldSubmitted,
                    onSaved: widget.onSaved,
                    style: AppTextStyles.button,
                    controller: widget.controller,
                    decoration: InputDecoration(
                      focusedBorder: !widget.obscureText
                          ? null
                          : OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                      enabledBorder: widget.errorText != null
                          ? OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: Colors.red, width: 2),
                            )
                          : widget.obscureText
                          ? OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 2),
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.obscureText == true)
                Container(
                  width: 72,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    border: Border(
                      bottom: BorderSide(
                        color: isFocused ? AppColors.primary : AppColors.lightGrey2,
                        width: 2,
                      ),
                      top: BorderSide(
                        color: isFocused ? AppColors.primary : AppColors.lightGrey2,
                        width: 2,
                      ),
                      right: BorderSide(
                        color: isFocused ? AppColors.primary : AppColors.lightGrey2,
                        width: 2,
                      ),
                    ),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: GestureDetector(
                    onTap: () => setState(() => obscure = !obscure),
                    child: Icon(
                      obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                ),
            ],
          ),

          if (widget.errorText != null) ...[
            const SizedBox(height: 4),
            Text(widget.errorText!, style: AppTextStyles.caption.copyWith(color: Colors.red)),
          ],
        ],
      ),
    );
  }
}
