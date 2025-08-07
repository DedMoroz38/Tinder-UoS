import 'package:dating_front/features/auth/presentation/providers/registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class Step3DateOfBirth extends ConsumerWidget {
  const Step3DateOfBirth({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registrationState = ref.watch(registrationProvider);
    final registrationNotifier = ref.read(registrationProvider.notifier);

    Future<void> selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: registrationState.dateOfBirth == null
            ? DateTime.now()
            : DateTime.parse(registrationState.dateOfBirth!),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
      );
      if (picked != null && picked != registrationState.dateOfBirth) {
        final formattedDate = DateFormat('yyyy-MM-dd').format(picked);
        print(formattedDate); // e.g., 2025-08-05
        registrationNotifier.setDateOfBirth(formattedDate); 
      }
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          ListTile(
            title: Text(
              registrationState.dateOfBirth == null
                  ? 'Select your date of birth'
                  : registrationState.dateOfBirth!,
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: () => selectDate(context),
          ),
        ],
      ),
    );
  }
} 