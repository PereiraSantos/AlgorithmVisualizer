import 'package:algorithm_visualizer/features/list/view_models/list_view_model.dart';
import 'package:algorithm_visualizer/features/list/widgets/card_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class ListView extends StatelessWidget {
  ListView({super.key});

  final ListViewModel listViewModel = ListViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Lista'), backgroundColor: Colors.white),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Colors.white,
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 10,
                    children: [
                      Form(
                        key: listViewModel.formKey,
                        child: TextFormField(
                          controller: listViewModel.valueController,
                          decoration: InputDecoration(
                            // Borda padrão quando o campo não está focado e não tem erro
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                            ),
                            // Borda quando o campo recebe o foco do usuário
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(color: Colors.grey, width: 2.0),
                            ),
                            // Borda quando ocorre um erro de validação
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(color: Colors.red, width: 1.5),
                            ),
                            // Borda quando o campo está focado E apresenta erro
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(color: Colors.redAccent, width: 2.0),
                            ),
                            // Borda quando o campo está desativado (enabled: false)
                            disabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: const BorderSide(color: Colors.black12, width: 1.0),
                            ),
                          ),
                          validator: (String? value) => listViewModel.validate(value),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                color: Colors.white,
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListenableBuilder(
                    listenable: listViewModel,
                    builder: (BuildContext context, Widget? child) {
                      final List<String> values = listViewModel.listModel.lists;

                      if (values.isEmpty) return Text('Nenhum valor adicionado.');
                      return Wrap(
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: values.mapIndexed((index, e) => CardWidget(index: index, value: e)).toList(),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      resizeToAvoidBottomInset: false,

      persistentFooterButtons: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Expanded(
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      side: BorderSide(color: Colors.grey),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all(Colors.white),
                ),
                onPressed: () => listViewModel.remove(),
                child: Text('Remover', style: TextStyle(color: Colors.grey)),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      side: BorderSide(color: Color.fromARGB(255, 71, 169, 250)),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 71, 169, 250)),
                ),
                onPressed: () => listViewModel.add(),
                child: Text('Adicionar', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
