import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/Home.dart';

import '../../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../../core/helpers/helper_ functions.dart';
import '../../bloc/operation_bloc.dart';

class TontineFormPage extends StatefulWidget {
  final String rubric;
  final String id;

  const TontineFormPage({super.key, required this.rubric, required this.id});

  static route({required String rubric, required String id}) =>
      MaterialPageRoute(
        builder: (context) => TontineFormPage(rubric: rubric, id: id),
      );

  @override
  State<TontineFormPage> createState() => _TontineFormPageState();
}

class _TontineFormPageState extends State<TontineFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _montantController = TextEditingController();
  final _dateController = TextEditingController();

  @override
  void initState() {
    _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  }

  _submitForm(String rubric, String id) {
    if (_formKey.currentState!.validate()) {
      final amount = _montantController.text as double;
      final date = _dateController.text as double;
      if (rubric == "presence") {
        context
            .read<OperationBloc>()
            .add(PresenceUpload(posterId: id, amount: amount, penalty: 0));
      }
      if (rubric == "tontine") {
        context
            .read<OperationBloc>()
            .add(TontineUpload(posterId: id, amount: amount, penalty: 0));
      }
      if (rubric == "largetontine") {
        context
            .read<OperationBloc>()
            .add(LargeTontineUpload(posterId: id, amount: amount, penalty: 0));
      }


      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Cotisation enregistrée"),
          content: Text("Montant : $amount FCFA"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );

      _formKey.currentState!.reset();
      _montantController.clear();
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tontine contribution"),
        backgroundColor: Colors.indigo,
      ),
      body: BlocConsumer<OperationBloc, OperationState>(
        listener: (context, state) {
          if (state is OperationFailure) {
            THelpersFunctions.showSnackBar(context, state.error);
          }
        },
        builder: (context, state) {
          if (state is OperationLoading) {
            return const CircularProgressIndicatorScreen();
          }

          if (state is OperationUploadSuccess) {
            Navigator.push(context, HomeScreen.route());
          }
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  // 💰 Montant
                  TextFormField(
                    controller: _montantController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                        labelText: "Amount (FCFA)",
                        prefixIcon: Icon(Icons.attach_money),
                        border: OutlineInputBorder(),
                        floatingLabelStyle: TextStyle(color: Colors.white)),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please entrer a valid amount";
                      }
                      if (double.tryParse(value) == null) {
                        return "Invalid amount";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // ✅ Bouton enregistrer
                  ElevatedButton.icon(
                    onPressed: _submitForm(widget.rubric,widget.id),
                    icon: const Icon(Icons.check),
                    label: const Text("Validate the billing"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      // minimumSize: const SizedBox(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
