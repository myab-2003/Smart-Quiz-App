import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/custom_text_form_field.dart';

class OptionField extends StatelessWidget {
  final int index;
  final TextEditingController optionController;
  final int groupValue;
  final ValueChanged<int?> onChanged;
  const OptionField({
    super.key,
    required this.index,
    required this.optionController,
    required this.groupValue,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.defaultSize!),
      child: Row(
        children: [
          Radio<int>(
            activeColor: Theme.of(context).primaryColor,
            value: index,
            groupValue: groupValue,
            onChanged: onChanged,
          ),
          Expanded(
            child: CustomTextFormField(
              controller: optionController,
              labelText: 'Option ${index + 1}',
              hintText: 'Enter option text',
              validator: (v) =>
                  v == null || v.isEmpty ? 'Enter option text' : null,
            ),
          ),
        ],
      ),
    );
  }
}
