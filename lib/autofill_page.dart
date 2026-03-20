import 'package:flutter/material.dart';
import 'package:flutter_autofill_service/flutter_autofill_service.dart';

class AutofillPage extends StatefulWidget {
  const AutofillPage({super.key});

  @override
  State<AutofillPage> createState() => _AutofillPageState();
}

class _AutofillPageState extends State<AutofillPage> {
  AutofillMetadata? metadata;

  @override
  void initState() {
    super.initState();
    loadMetadata();
  }

  Future<void> loadMetadata() async {
    final data = await AutofillService().autofillMetadata;

    print(data?.webDomains); //

    setState(() {
      metadata = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    AutofillWebDomain? domain = metadata?.webDomains?.isNotEmpty == true
        ? metadata!.webDomains!.first
        : null;

    String? package = metadata?.packageNames?.isNotEmpty == true
        ? metadata!.packageNames!.first
        : null;

    print('Domain: $domain');
    print('Package: $package');
    return Scaffold(
      appBar: AppBar(title: const Text('Autofill')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Domain: ${metadata?.webDomains}'),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                fillNow();
              },
              child: const Text('Fill test credentials'),
            ),
          ],
        ),
      ),
    );
  }

  void fillNow() {
    AutofillService().resultWithDataset(
      label: 'example.com',
      username: 'test@example.com',
      password: '123456',
    ); // 👈 TU

    Navigator.pop(context); // zamknij ekran
  }
}