import 'package:flutter/material.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/core/widgets/custome_text.dart';

class VisaCustomWidget extends StatefulWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const VisaCustomWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  State<VisaCustomWidget> createState() => _VisaCustomWidgetState();
}

class _VisaCustomWidgetState extends State<VisaCustomWidget> {
  @override
  Widget build(BuildContext context) {
    final bool isSelected = widget.value == widget.groupValue;

    return GestureDetector(
      onTap: () => widget.onChanged(widget.value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.background : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColor.primary : Colors.white70,
            width: 1.5,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppColor.surface.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(widget.imagePath, width: 75),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: widget.title,
                    weight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  CustomText(
                    text: widget.subtitle,
                    weight: FontWeight.normal,
                    color: AppColor.textSecondary,
                    size: 15,
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: widget.value,
              groupValue: widget.groupValue,
              onChanged: widget.onChanged,
              activeColor: AppColor.primary,
            ),
          ],
        ),
      ),
    );
  }
}
