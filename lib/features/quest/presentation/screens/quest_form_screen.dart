import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:solo_lifeeling/features/quest/domain/entities/quest.dart';
import 'package:solo_lifeeling/features/quest/presentation/providers/quest_list_provider.dart';
import 'package:solo_lifeeling/shared/enums/quest_category.dart';

class QuestFormScreen extends ConsumerStatefulWidget {
  final int? questId;

  const QuestFormScreen({super.key, this.questId});

  @override
  ConsumerState<QuestFormScreen> createState() => _QuestFormScreenState();
}

class _QuestFormScreenState extends ConsumerState<QuestFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameController;
  late TextEditingController _xpController;
  late TextEditingController _rewardController;
  late TextEditingController _descController;
  
  QuestCategory _selectedCategory = QuestCategory.work;
  DateTime _startDate = DateTime.now();
  DateTime? _endDate;
  
  final _dateFormat = DateFormat('yyyy-MM-dd');

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _xpController = TextEditingController(text: '100');
    _rewardController = TextEditingController();
    _descController = TextEditingController();
    
    if (widget.questId != null) {
      _loadQuestData();
    }
  }
  
  Future<void> _loadQuestData() async {
    final quest = await ref.read(questDetailProvider(widget.questId!).future);
    if (quest != null && mounted) {
      setState(() {
        _nameController.text = quest.name;
        _xpController.text = quest.xp.toString();
        _rewardController.text = quest.reward ?? '';
        _descController.text = quest.description ?? '';
        _selectedCategory = quest.category;
        _startDate = quest.startDate;
        _endDate = quest.endDate;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _xpController.dispose();
    _rewardController.dispose();
    _descController.dispose();
    super.dispose();
  }
  
  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final initialDate = isStart ? _startDate : (_endDate ?? _startDate);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    
    if (picked != null && mounted) {
      setState(() {
        if (isStart) {
          _startDate = picked;
          if (_endDate != null && _endDate!.isBefore(_startDate)) {
            _endDate = _startDate;
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _saveQuest() {
    if (_formKey.currentState!.validate()) {
      final quest = Quest(
        id: widget.questId,
        name: _nameController.text,
        description: _descController.text.isEmpty ? null : _descController.text,
        category: _selectedCategory,
        xp: int.tryParse(_xpController.text) ?? 0,
        reward: _rewardController.text.isEmpty ? null : _rewardController.text,
        startDate: _startDate,
        endDate: _endDate,
      );

      if (widget.questId == null) {
        ref.read(questListProvider.notifier).addQuest(quest);
      } else {
        ref.read(questListProvider.notifier).updateQuest(quest);
      }
      
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.questId == null ? 'Create Quest' : 'Edit Quest'),
        actions: [
          if (widget.questId != null)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                ref.read(questListProvider.notifier).deleteQuest(widget.questId!);
                context.pop();
              },
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name *'),
              validator: (value) => value == null || value.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Start Date *'),
              subtitle: Text(_dateFormat.format(_startDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _pickDate(context, true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('End Date'),
              subtitle: Text(_endDate != null ? _dateFormat.format(_endDate!) : 'Optional'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _pickDate(context, false),
            ),
            DropdownButtonFormField<QuestCategory>(
              value: _selectedCategory,
              decoration: const InputDecoration(labelText: 'Category *'),
              items: QuestCategory.values.map((c) {
                return DropdownMenuItem(
                  value: c,
                  child: Text(c.label),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedCategory = val);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _xpController,
              decoration: const InputDecoration(labelText: 'XP Reward *'),
              keyboardType: TextInputType.number,
              validator: (value) => value == null || value.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rewardController,
              decoration: const InputDecoration(labelText: 'Reward'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _saveQuest,
              child: const Text('Save Quest'),
            ),
          ],
        ),
      ),
    );
  }
}
