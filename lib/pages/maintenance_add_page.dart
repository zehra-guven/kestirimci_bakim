import 'package:flutter/material.dart';
import 'package:kestirimci_bakim/models/machine.dart';

class MaintenanceAddPage extends StatefulWidget {
  final Machine machine;

  const MaintenanceAddPage({
    super.key,
    required this.machine,
  });

  @override
  State<MaintenanceAddPage> createState() => _MaintenanceAddPageState();
}

class _MaintenanceAddPageState extends State<MaintenanceAddPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController personnelCtrl = TextEditingController();
  final TextEditingController actionCtrl = TextEditingController();
  final TextEditingController faultCtrl = TextEditingController();
  final TextEditingController suggestionCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Yeni Bakım Kaydı"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _readonlyField("Makine", widget.machine.name),
              _input(dateCtrl, "Tarih (gg.aa.yyyy)"),
              _input(personnelCtrl, "Servis Personeli"),
              _input(actionCtrl, "İşlem / Kontrol"),
              _input(faultCtrl, "Tespit Edilen Arıza"),
              _input(suggestionCtrl, "Öneri / Yapılan"),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text("Kaydı Kaydet"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        validator: (v) =>
            v == null || v.isEmpty ? "Bu alan zorunlu" : null,
      ),
    );
  }

  Widget _readonlyField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: value,
        enabled: false,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
