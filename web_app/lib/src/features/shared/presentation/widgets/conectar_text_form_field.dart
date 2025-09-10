import 'package:flutter/material.dart';
import 'package:web_app/src/core/theme/app_text_styles.dart';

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
    this.width = 300,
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
        children: [
          TextFormField(
            obscureText: obscure,
            onChanged: widget.onChanged,
            validator: widget.validator,
            onFieldSubmitted: widget.onFieldSubmitted,

            onSaved: widget.onSaved,
            style: AppTextStyles.button,
            controller: widget.controller,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: AppTextStyles.button,

              suffix: widget.obscureText
                  ? GestureDetector(
                      onTap: () => setState(() => obscure = !obscure),
                      child: Icon(obscure ? Icons.visibility_off : Icons.visibility, size: 16),
                    )
                  : null,
              enabledBorder: widget.errorText != null
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.red),
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),

          if (widget.errorText != null) ...[
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.errorText!,
                style: AppTextStyles.caption.copyWith(color: Colors.red),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
