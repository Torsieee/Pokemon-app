import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/pokemon_summary_bloc.dart';
import '../../bloc/pokemon_summary_event.dart';
import '../../model/pokemon_summary.dart';

class NicknameForm extends StatefulWidget {
  final PokemonSummary pokemon;

  const NicknameForm({super.key, required this.pokemon});

  @override
  State<NicknameForm> createState() => _NicknameFormState();
}

class _NicknameFormState extends State<NicknameForm> {
  final formKey = GlobalKey<FormState>();
  final nicknameController = TextEditingController();

  @override
  void dispose() {
    nicknameController.dispose();
    super.dispose();
  }

  String? validateNickname(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a nickname';
    }

    if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value.trim())) {
      return 'Letters only';
    }

    return null;
  }

  void onSavePressed() {
    if (formKey.currentState!.validate()) {
      String nickname = nicknameController.text.trim();
      context.read<PokemonSummaryBloc>().add(
        SavePokemon(widget.pokemon, nickname),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: nicknameController,
            decoration: const InputDecoration(
              labelText: 'Nickname',
              border: OutlineInputBorder(),
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
            ],
            validator: validateNickname,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSavePressed,
              child: const Text('Save'),
            ),
          ),
        ],
      ),
    );
  }
}
