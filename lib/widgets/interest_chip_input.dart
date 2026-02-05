import 'package:flutter/material.dart';

class InterestChipInput extends StatefulWidget {
  final void Function(List<String>) onChanged;
  const InterestChipInput({super.key, required this.onChanged});

  @override
  State<InterestChipInput> createState() => _InterestChipInputState();
}

class _InterestChipInputState extends State<InterestChipInput> {
  final controller = TextEditingController();
  final List<String> interests = [];

  void addInterest(String v) {
    final value = v.trim();
    if (value.isEmpty) return;
    if (interests.any((e) => e.toLowerCase() == value.toLowerCase())) return;

    setState(() => interests.add(value));
    widget.onChanged(interests);
    controller.clear();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: "Centres d'intérêts (ex: foot, expo, poterie...)",
            suffixIcon: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => addInterest(controller.text),
            ),
          ),
          onSubmitted: addInterest,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: interests
              .map(
                (i) => Chip(
                  label: Text(i),
                  onDeleted: () {
                    setState(() => interests.remove(i));
                    widget.onChanged(interests);
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
