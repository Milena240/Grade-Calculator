import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../bloc/grade_calculator_bloc.dart';
import '../../bloc/grade_calculator_event.dart';

class HomeworkListView extends StatelessWidget {
  const HomeworkListView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<GradeCalculatorBloc>();
    return BlocBuilder<GradeCalculatorBloc, GradeCalculatorState>(
      buildWhen: (p, c) => p.grades.homeworks != c.grades.homeworks,
      builder: (context, state) {
        final homeworks = state.grades.homeworks;

        final double homeworkAverage = homeworks.isEmpty
            ? 0.0
            : homeworks.reduce((a, b) => a + b) / homeworks.length;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Homeworks (${homeworks.length} items, Avg: ${homeworkAverage.toStringAsFixed(1)}) (20%)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton.icon(
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('ADD'),
                  onPressed: () => bloc.add(const HomeworkAdded(grade: 100)),
                ),
                TextButton(
                  onPressed: () => bloc.add(HomeworksReset()),
                  child: const Text('RESET', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (homeworks.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Text('No homework grades added.'),
              ),
            ...AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 375),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(child: widget),
              ),
              children: List.generate(
                homeworks.length,
                    (index) => _HomeworkListItem(
                  index: index,
                  grade: homeworks[index],
                  onChanged: (grade) => bloc.add(HomeworkUpdated(index: index, grade: grade)),
                  onRemove: () => bloc.add(HomeworkRemoved(index: index)),
                ),
              ),
            ),
            const Divider(),
          ],
        );
      },
    );
  }
}

class _HomeworkListItem extends StatefulWidget {
  final int index;
  final int grade;
  final ValueChanged<int> onChanged;
  final VoidCallback onRemove;

  const _HomeworkListItem({
    required this.index,
    required this.grade,
    required this.onChanged,
    required this.onRemove,
  });

  @override
  State<_HomeworkListItem> createState() => __HomeworkListItemState();
}

class __HomeworkListItemState extends State<_HomeworkListItem> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.grade.toString());
  }

  @override
  void didUpdateWidget(_HomeworkListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.grade.toString() != _controller.text) {
      _controller.text = widget.grade.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    final grade = int.tryParse(value) ?? 0;
    widget.onChanged(grade);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'Homework ${widget.index + 1}',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            flex: 1,
            child: TextFormField(
              controller: _controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '0-100',
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
              onChanged: _onChanged,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle, color: Colors.red),
            onPressed: widget.onRemove,
          ),
        ],
      ),
    );
  }
}