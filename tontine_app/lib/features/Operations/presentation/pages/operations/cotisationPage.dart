import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/TontineFormPage.dart';

import '../../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../../core/helpers/helper_ functions.dart';
import '../../../../Auth/presentation/bloc/auth_bloc.dart';
import '../../bloc/operation_bloc.dart';

class CotisationPage extends StatefulWidget {
  final String rubric;
  final String iduser;

  const CotisationPage({super.key, required this.rubric, required this.iduser});

  @override
  State<CotisationPage> createState() => _CotisationPageState();

  static route({
    required String rubric,
    required String iduser,
  }) =>
      MaterialPageRoute(
        builder: (context) => CotisationPage(
          rubric: rubric,
          iduser: iduser,
        ),
      );
}

class _CotisationPageState extends State<CotisationPage> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthGetUser());
    context
        .read<OperationBloc>()
        .add(LargeTontineByIdUpload(id: widget.iduser));
    context.read<OperationBloc>().add(PresenceByIdUpload(id: widget.iduser));
    context.read<OperationBloc>().add(TontineByIdUpload(id: widget.iduser));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My ${widget.rubric}s"),
        backgroundColor: Colors.indigo,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // action pour cotiser
          Navigator.push(context, TontineFormPage.route(rubric: widget.rubric,id: widget.iduser));
        },
        icon: const Icon(Icons.payment),
        label: const Text("Billing now"),
        backgroundColor: Colors.green,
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
          if (state is TontinesDisplaySuccess && widget.rubric == "tontine") {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: state.tontines.length,
                itemBuilder: ((context, index) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today,
                          color: Colors.indigo),
                      title: Text(
                          "Subcription of ${DateTime.parse(state.tontines[index].time).month}"),
                      subtitle: Text("Date: ${state.tontines[index].time}"),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.tontines[index].amount as String,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                  (state.tontines[index].penalty == 0
                                      ? Icons.check_circle
                                      : Icons.schedule),
                                  color: (state.tontines[index].penalty == 0
                                      ? Colors.green
                                      : Colors.orange),
                                  size: 16),
                              const SizedBox(width: 4),
                              Text(
                                  state.tontines[index].penalty == 0
                                      ? "Paid"
                                      : "Unpaid",
                                  style: TextStyle(
                                      color: (state.tontines[index].penalty == 0
                                          ? Colors.green
                                          : Colors.orange))),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ),
            );
          }

          if (state is PresencesDisplaySuccess && widget.rubric == "presence") {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: state.presences.length,
                itemBuilder: ((context, index) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today,
                          color: Colors.indigo),
                      title: Text(
                          "Subcription of ${DateTime.parse(state.presences[index].time).month}"),
                      subtitle: Text("Date: ${state.presences[index].time}"),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.presences[index].amount as String,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                  (state.presences[index].penalty == 0
                                      ? Icons.check_circle
                                      : Icons.schedule),
                                  color: (state.presences[index].penalty == 0
                                      ? Colors.green
                                      : Colors.orange),
                                  size: 16),
                              const SizedBox(width: 4),
                              Text(
                                  state.presences[index].penalty == 0
                                      ? "Paid"
                                      : "Unpaid",
                                  style: TextStyle(
                                      color:
                                          (state.presences[index].penalty == 0
                                              ? Colors.green
                                              : Colors.orange))),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ),
            );
          }
          if (state is LargeTontinesDisplaySuccess &&
              widget.rubric == "largetontine") {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: state.largeTontine.length,
                itemBuilder: ((context, index) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today,
                          color: Colors.indigo),
                      title: Text(
                          "Subcription of ${DateTime.parse(state.largeTontine[index].time).month}"),
                      subtitle: Text("Date: ${state.largeTontine[index].time}"),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.largeTontine[index].amount as String,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                  (state.largeTontine[index].penalty == 0
                                      ? Icons.check_circle
                                      : Icons.schedule),
                                  color: (state.largeTontine[index].penalty == 0
                                      ? Colors.green
                                      : Colors.orange),
                                  size: 16),
                              const SizedBox(width: 4),
                              Text(
                                  state.largeTontine[index].penalty == 0
                                      ? "Paid"
                                      : "Unpaid",
                                  style: TextStyle(
                                      color:
                                          (state.largeTontine[index].penalty ==
                                                  0
                                              ? Colors.green
                                              : Colors.orange))),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
