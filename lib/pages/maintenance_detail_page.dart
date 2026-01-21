import 'package:flutter/material.dart';
import '../models/machine.dart';

class MaintenanceDetailPage extends StatelessWidget {
  final Machine machine;

  const MaintenanceDetailPage({
    super.key,
    required this.machine,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: Text("${machine.name} • Bakım Detayı"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===================== MAKİNE BİLGİLERİ =====================
            _sectionTitle("Makine Bilgileri"),
            _infoCard([
              _infoRow("Makine", machine.name),
              _infoRow("Durum", machine.status),
              _infoRow("Seri No", machine.id),
            ]),

            const SizedBox(height: 24),

            // ===================== OPERATÖR NOTLARI =====================
            _sectionTitle("Operatör Notları"),
            _maintenanceCard(
              date: "12.11.2024",
              machine: machine.name,
              staff: "Operatör Ahmet Y.",
              action: "Günlük kontrol",
              fault: "Titreşim artışı gözlemlendi",
              suggestion: "Bakım ekibine bildirildi",
            ),

            const SizedBox(height: 16),
                
            _maintenanceCard(
              date: "15.12.2024",
              machine: machine.name,
              staff: "Operatör Mehmet Y.",
              action: "Aylık kontrol",
              fault: "Yüksek ses gözlemlendi",
              suggestion: "Bakım ekibine bildirildi",
            ),


            // ===================== BAKIMCI KAYITLARI =====================
            _sectionTitle("Bakımcı Kayıtları"),
            _maintenanceCard(
              date: "13.11.2024",
              machine: machine.name,
              staff: "Servis Teknisyeni Mehmet K.",
              action: "Rulman kontrolü ve ayar",
              fault: "Rulman boşluğu",
              suggestion: "Rulman değişimi önerildi",
            ),

            const SizedBox(height: 32),

            // ===================== YENİ KAYIT EKLE =====================
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // ileride MaintenanceAddForm açılacak
                },
                icon: const Icon(Icons.add),
                label: const Text("Yeni Bakım Kaydı Ekle"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ===================== UI PARÇALARI =====================

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoCard(List<Widget> children) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: children),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _maintenanceCard({
    required String date,
    required String machine,
    required String staff,
    required String action,
    required String fault,
    required String suggestion,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _maintenanceRow(Icons.calendar_today, "Tarih", date),
            _maintenanceRow(Icons.precision_manufacturing, "Makine", machine),
            _maintenanceRow(Icons.person, "Servis Personeli", staff),
            _maintenanceRow(Icons.build, "İşlem / Kontrol", action),
            _maintenanceRow(Icons.warning, "Tespit Edilen Arıza", fault),
            _maintenanceRow(Icons.lightbulb, "Öneri / Yapılan", suggestion),
          ],
        ),
      ),
    );
  }

  Widget _maintenanceRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 10),
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
