import 'package:flutter/material.dart';

class NoteFormWidget extends StatefulWidget {
  const NoteFormWidget({
    super.key,
    this.initialTitle = '',
    this.initialBody = '',
    required this.onSave,
  });

  final String initialTitle;
  final String initialBody;
  final void Function(String title, String body) onSave;

  @override
  State<NoteFormWidget> createState() => _NoteFormWidgetState();
}

class _NoteFormWidgetState extends State<NoteFormWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle)
      ..addListener(_handleChange);
    _bodyController = TextEditingController(text: widget.initialBody)
      ..addListener(_handleChange);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _handleChange() {
    setState(() {});
  }

  bool get _isTitleValid => _titleController.text.trim().isNotEmpty;
  bool get _isBodyValid => _bodyController.text.trim().length >= 10;
  bool get _isFormValid => _isTitleValid && _isBodyValid;

  void _submit() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    widget.onSave(
      _titleController.text.trim(),
      _bodyController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            key: const Key('titleField'),
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if ((value ?? '').trim().isEmpty) {
                return 'Title is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            key: const Key('bodyField'),
            controller: _bodyController,
            maxLines: 5,
            decoration: InputDecoration(
              labelText: 'Body',
              border: const OutlineInputBorder(),
              counterText: '${_bodyController.text.length} chars',
            ),
            validator: (value) {
              if ((value ?? '').trim().length < 10) {
                return 'Body must be at least 10 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            key: const Key('saveButton'),
            onPressed: _isFormValid ? _submit : null,
            icon: const Icon(Icons.save),
            label: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
