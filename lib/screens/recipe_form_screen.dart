import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';

class RecipeFormScreen extends StatefulWidget {
  final Recipe? recipe;

  const RecipeFormScreen({super.key, this.recipe});

  @override
  State<RecipeFormScreen> createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends State<RecipeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _ingredientsController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.recipe?.name ?? '');
    _ingredientsController =
        TextEditingController(text: widget.recipe?.ingredients ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final recipeProvider = Provider.of<RecipeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipe == null ? 'เพิ่มสูตรอาหาร' : 'แก้ไขสูตรอาหาร'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'ชื่อเมนู'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'กรุณากรอกชื่อเมนู' : null,
              ),
              TextFormField(
                controller: _ingredientsController,
                decoration: const InputDecoration(labelText: 'ส่วนผสม'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'กรุณากรอกส่วนผสม' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;

                  final recipe = Recipe(
                    id: widget.recipe?.id,
                    name: _nameController.text,
                    ingredients: _ingredientsController.text,
                    imagePath:
                        widget.recipe?.imagePath ?? 'assets/images/default_logo.png',
                  );

                  if (widget.recipe == null) {
                    await recipeProvider.addRecipe(recipe);
                  } else {
                    await recipeProvider.updateRecipe(recipe);
                  }

                  if (mounted) Navigator.pop(context);
                },
                child: Text(widget.recipe == null ? 'เพิ่มสูตร' : 'บันทึกการแก้ไข'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
