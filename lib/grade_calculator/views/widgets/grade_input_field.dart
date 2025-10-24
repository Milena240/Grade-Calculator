import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/grade_calculator_bloc.dart';
import '../../bloc/grade_calculator_event.dart';

class GradeInputField extends StatefulWidget {
  final String label;
  final String fieldName;
  final int initialValue;

  const GradeInputField({
    required this.label,
    required this.fieldName,
    required this.initialValue,
    super.key,
  });

  @override
  State<GradeInputField> createState() => _GradeInputFieldState();
}

class _GradeInputFieldState extends State<GradeInputField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue.toString());
  }

  @override
  void didUpdateWidget(GradeInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue.toString() != _controller.text) {
      _controller.text = widget.initialValue.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    final grade = int.tryParse(value) ?? 0;
    context.read<GradeCalculatorBloc>().add(
      GradeUpdated(fieldName: widget.fieldName, grade: grade),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              widget.label,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            flex: 2,
            child: TextFormField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '0-100',
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
              onChanged: _onChanged,
            ),
          ),
        ],
      ),
    );
  }
}