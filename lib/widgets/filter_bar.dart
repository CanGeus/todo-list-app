import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              _buildFilterChip(context, provider, 'All', TaskFilter.all),
              const SizedBox(width: 8),
              _buildFilterChip(context, provider, 'Pending', TaskFilter.pending),
              const SizedBox(width: 8),
              _buildFilterChip(
                  context, provider, 'Completed', TaskFilter.completed),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(BuildContext context, TaskProvider provider,
      String label, TaskFilter filter) {
    final isSelected = provider.filter == filter;
    final primaryColor = Theme.of(context).primaryColor;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          provider.setFilter(filter);
        }
      },
      selectedColor: primaryColor.withOpacity(0.2),
      labelStyle: TextStyle(
        color: isSelected ? primaryColor : Colors.grey[600],
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? primaryColor : Colors.grey[300]!,
        ),
      ),
      backgroundColor: Colors.transparent,
      showCheckmark: false,
    );
  }
}
