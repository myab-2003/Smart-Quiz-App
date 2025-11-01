import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Addcatogery/Data/Controller/add_catogery_controller.dart';
import 'package:quizapp/features/Addcatogery/presentation/widget/catogery_form_fields.dart';
import 'package:quizapp/features/Addcatogery/presentation/widget/save_catogery_button.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
class Addcatogerybody extends StatefulWidget {
  const Addcatogerybody({super.key, this.catogery});
  final Catogorey? catogery;
  @override
  State<Addcatogerybody> createState() => _AddcatogerybodyState();
}
class _AddcatogerybodyState extends State<Addcatogerybody> {
  final formkey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  bool isLoading = false;
  final AddCatogeryController controller = AddCatogeryController();
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.catogery?.name ?? '');
    descriptionController = TextEditingController(
      text: widget.catogery?.description ?? '',
    );
  }
  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () =>
          controller.onWillPop(context, nameController, descriptionController),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.defaultSize! * 2,
          vertical: SizeConfig.defaultSize! * 2,
        ),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                title: 'Category Details',
                style: Styles.textStyle6,
              ),
              SizedBox(height: SizeConfig.defaultSize! * 1),
              CustomText(
                title: 'Create a new category for organizing your quizzes',
                style: Styles.textStyle7.copyWith(color: Kgreycolor),
              ),
              SizedBox(height: SizeConfig.defaultSize! * 3),
              CatogeryFormFields(
                nameController: nameController,
                descriptionController: descriptionController,
              ),
              SizedBox(height: SizeConfig.defaultSize! * 5),
              SaveCatogeryButton(
                isLoading: isLoading,
                isEditing: widget.catogery != null,
                onPressed: () => controller.saveCatogery(
                  context: context,
                  formKey: formkey,
                  nameController: nameController,
                  descriptionController: descriptionController,
                  catogery: widget.catogery,
                  onLoading: () => setState(() => isLoading = true),
                  onFinish: () => setState(() => isLoading = false),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
