import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/event.dart';
import '../../../shared/widgets/campus_button.dart';
import '../../../shared/widgets/campus_input.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _capacityController = TextEditingController();

  String? _imagePreviewUrl;
  DateTime? _startDate;
  TimeOfDay? _startTime;
  DateTime? _endDate;
  TimeOfDay? _endTime;
  EventCategory _selectedCategory = EventCategory.social;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  void _addMockImage() {
    setState(() {
      _imagePreviewUrl = 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/1200/800';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer un événement'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: CampusButton(
              text: 'Créer',
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  // TODO: Implement event creation logic
                  context.pop();
                }
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Header
              InkWell(
                onTap: _addMockImage,
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: AppRadius.radiusLG,
                    image: _imagePreviewUrl != null
                        ? DecorationImage(image: NetworkImage(_imagePreviewUrl!), fit: BoxFit.cover)
                        : null,
                  ),
                  child: _imagePreviewUrl == null
                      ? const Center(child: Icon(LucideIcons.imagePlus, size: 48))
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Title & Description
              CampusInput(label: 'Titre de l\'événement', controller: _titleController, validator: (v) => v!.isEmpty ? 'Champ requis' : null),
              const SizedBox(height: AppSpacing.md),
              CampusInput(label: 'Description', controller: _descriptionController, maxLines: 4, validator: (v) => v!.isEmpty ? 'Champ requis' : null),
              const SizedBox(height: AppSpacing.lg),

              // Date & Time Pickers
              Row(
                children: [
                  Expanded(child: _buildDateTimePicker(context, label: 'Début', date: _startDate, time: _startTime, onDateChanged: (d) => setState(() => _startDate = d), onTimeChanged: (t) => setState(() => _startTime = t))),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: _buildDateTimePicker(context, label: 'Fin', date: _endDate, time: _endTime, onDateChanged: (d) => setState(() => _endDate = d), onTimeChanged: (t) => setState(() => _endTime = t))),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              // Other fields
              CampusInput(label: 'Lieu', controller: _locationController, prefixIcon: const Icon(LucideIcons.mapPin, size: 20)),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<EventCategory>(
                      value: _selectedCategory,
                      items: EventCategory.values.map((c) => DropdownMenuItem(value: c, child: Text(c.displayName))).toList(),
                      onChanged: (v) => setState(() => _selectedCategory = v!),
                      decoration: const InputDecoration(labelText: 'Catégorie', border: OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CampusInput(label: 'Capacité', controller: _capacityController, keyboardType: TextInputType.number, prefixIcon: const Icon(LucideIcons.users, size: 20)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateTimePicker(BuildContext context, {required String label, DateTime? date, TimeOfDay? time, required ValueChanged<DateTime> onDateChanged, required ValueChanged<TimeOfDay> onTimeChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        InkWell(
          onTap: () async {
            final newDate = await showDatePicker(context: context, initialDate: date ?? DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
            if (newDate != null) onDateChanged(newDate);
          },
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(border: Border.all(color: Theme.of(context).dividerColor), borderRadius: AppRadius.radiusMD),
            child: Row(children: [const Icon(LucideIcons.calendar, size: 20), const SizedBox(width: AppSpacing.sm), Text(date != null ? '${date!.day}/${date!.month}/${date!.year}' : 'Choisir date')]),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        InkWell(
          onTap: () async {
            final newTime = await showTimePicker(context: context, initialTime: time ?? TimeOfDay.now());
            if (newTime != null) onTimeChanged(newTime);
          },
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(border: Border.all(color: Theme.of(context).dividerColor), borderRadius: AppRadius.radiusMD),
            child: Row(children: [const Icon(LucideIcons.clock, size: 20), const SizedBox(width: AppSpacing.sm), Text(time != null ? time.format(context) : 'Choisir heure')]),
          ),
        ),
      ],
    );
  }
}
