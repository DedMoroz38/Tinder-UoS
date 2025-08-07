import 'package:dating_front/features/auth/presentation/providers/registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Step2NameSurname extends ConsumerWidget {
  const Step2NameSurname({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registrationState = ref.watch(registrationProvider);
    final registrationNotifier = ref.read(registrationProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextFormField(
            initialValue: registrationState.name,
            decoration: const InputDecoration(labelText: 'Name'),
            onChanged: registrationNotifier.setName,
          ),
        ],
      ),
    );
  }
} 