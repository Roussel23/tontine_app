
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CotisationFormPage extends StatefulWidget {
  final String rubrique;
  final String membre;

  const CotisationFormPage({
    super.key,
    required this.rubrique,
    required this.membre,
  });


  @override
  State<CotisationFormPage> createState() => _CotisationFormPageState();
}

class _CotisationFormPageState extends State<CotisationFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _montantController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  String? _selectedMode;

  final List<String> modes = ['Espèces', 'Mobile Money', 'Virement'];

  @override
  void dispose() {
    _montantController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2026),
    );
    if (picked != null) {
      _dateController.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final montant = _montantController.text;
      final date = _dateController.text;

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Cotisation enregistrée"),
          content: Text(
            "Membre : ${widget.membre}\n"
                "Rubrique : ${widget.rubrique}\n"
                "Montant : $montant FCFA\n"
                "Date : $date\n"
                "Mode : $_selectedMode",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cotisation - ${widget.membre}"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text("Rubrique : ${widget.rubrique}", style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _montantController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Montant (FCFA)",
                  border: OutlineInputBorder(),
                  floatingLabelStyle: TextStyle(color: Colors.white),
                ),
                validator: (value) =>
                (value == null || value.isEmpty) ? "Veuillez entrer un montant" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _selectDate,
                decoration: const InputDecoration(
                  labelText: "Date de cotisation",
                  border: OutlineInputBorder(),
                  floatingLabelStyle: TextStyle(color: Colors.white),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) =>
                (value == null || value.isEmpty) ? "Veuillez choisir une date" : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedMode,
                items: modes
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedMode = val),
                decoration: const InputDecoration(
                  labelText: "Mode de paiement",
                  border: OutlineInputBorder(),
                  floatingLabelStyle: TextStyle(color: Colors.white),
                ),
                validator: (val) =>
                val == null ? "Veuillez choisir un mode de paiement" : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _submitForm,
                icon: const Icon(Icons.check),
                label: const Text("Valider"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
