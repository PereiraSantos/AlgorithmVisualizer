import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  ListPage({super.key});

  List<Widget> lita = [
    Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: const Text('AH')),
            ),
            Text('0'),
          ],
        ),
      ),
    ),
    Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: const Text('AH')),
            ),
            Text('1'),
          ],
        ),
      ),
    ),
    Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: const Text('AH')),
            ),
            Text('2'),
          ],
        ),
      ),
    ),
    Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: const Text('AH')),
            ),
            Text('3'),
          ],
        ),
      ),
    ),
    Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: const Text('AH')),
            ),
            Text('3'),
          ],
        ),
      ),
    ),
    Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(1.0),
              decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
              child: CircleAvatar(backgroundColor: Colors.white, child: const Text('AH')),
            ),
            Text('3'),
          ],
        ),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Lista'), backgroundColor: Colors.white),
      body: SingleChildScrollView(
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
                    TextFormField(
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
                    ),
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
                            onPressed: () {},
                            child: Text('Adicionar', style: TextStyle(color: Colors.grey)),
                          ),
                        ),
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
                            onPressed: () {},
                            child: Text('Remover', style: TextStyle(color: Colors.grey)),
                          ),
                        ),
                      ],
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
                child: Wrap(spacing: 8.0, runSpacing: 4.0, children: lita.map((e) => e).toList()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
