
import 'package:flutter/material.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/CotisationFormPage.dart';


class CotisationAdminPage extends StatefulWidget
{
  @override
  State<CotisationAdminPage> createState() => _CotisationAdminPageState();
  static route() => MaterialPageRoute(
    builder: (context) => CotisationAdminPage(),
  );
}

class _CotisationAdminPageState extends State<CotisationAdminPage> {
  final List<String> rubriques = ["Grande tontine", "Tontine", "Présence"];

  final Map<String, List<String>> membresParRubrique = {
    "Grande tontine": ["Marie Tchounga", "Joseph Kamga"],
    "Tontine": ["Valérie Ndongo", "Aline Bemba"],
    "Présence": ["Albert Toko", "Jean Biloa"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Administration des cotisations"),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: rubriques.length,
        itemBuilder: (context, index) {
          final rubrique = rubriques[index];
          final membres = membresParRubrique[rubrique]!;

          return ExpansionTile(
            title: Text(rubrique, style: const TextStyle(fontWeight: FontWeight.bold)),
            children: membres.map((membre) {
              return ListTile(
                title: Text(membre),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CotisationFormPage(
                        rubrique: rubrique,
                        membre: membre,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
