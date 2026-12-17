import 'package:flutter/material.dart';
import 'data/inkingi_data.dart';

void main() {
  runApp(const InkingiApp());
}

class InkingiApp extends StatefulWidget {
  const InkingiApp({super.key});

  @override
  State<InkingiApp> createState() => _InkingiAppState();
}

class _InkingiAppState extends State<InkingiApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<EnvReport> _reports = List.from(initialEnvReports);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'INKINGI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFF0277BD),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F7F4),
      ),
      home: !_entered
          ? InkingiWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : InkingiMainShell(
              isKirundi: _isKirundi,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddReport: (r) => setState(() => _reports.insert(0, r)),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class InkingiWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const InkingiWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.eco, color: Colors.white, size: 36),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'INKINGI',
                          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Dukingire ibidukikije uno musi, dukize ubuzima n’ejo hazaza. »'
                        : '« Protéger notre environnement aujourd’hui, préserver nos vies et notre avenir demain. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Urubuga rwo gukingira ibidukikije no gukinga ibiza mu Burundi.'
                        : 'Plateforme intégrée de protection de l’environnement et de prévention des catastrophes.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura' : 'Entrer dans INKINGI',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InkingiMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<EnvReport> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<EnvReport> onAddReport;
  final VoidCallback onBackHome;

  const InkingiMainShell({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onLanguageChanged,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<InkingiMainShell> createState() => _InkingiMainShellState();
}

class _InkingiMainShellState extends State<InkingiMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      ReportDangerScreen(isKirundi: rn, reports: widget.reports, onAddReport: widget.onAddReport),
      RiskMapListScreen(isKirundi: rn, reports: widget.reports),
      AlertsScreen(isKirundi: rn),
      CampaignsScreen(isKirundi: rn),
      ClimateAcademyScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: const Text('INKINGI', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.warning_amber_outlined),
            selectedIcon: const Icon(Icons.warning_amber),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.map_outlined),
            selectedIcon: const Icon(Icons.map),
            label: rn ? 'Ikarata' : 'Risques',
          ),
          NavigationDestination(
            icon: const Icon(Icons.cloud_outlined),
            selectedIcon: const Icon(Icons.cloud),
            label: rn ? 'Ikirere' : 'Alertes',
          ),
          NavigationDestination(
            icon: const Icon(Icons.forest_outlined),
            selectedIcon: const Icon(Icons.forest),
            label: rn ? 'Ibikorwa' : 'Agir',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Inyigisho' : 'Climat',
          ),
        ],
      ),
    );
  }
}

class ReportDangerScreen extends StatefulWidget {
  final bool isKirundi;
  final List<EnvReport> reports;
  final ValueChanged<EnvReport> onAddReport;

  const ReportDangerScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<ReportDangerScreen> createState() => _ReportDangerScreenState();
}

class _ReportDangerScreenState extends State<ReportDangerScreen> {
  String _type = 'INONDATION';
  String _location = 'Bujumbura Mairie';
  String _urgency = 'Moyenne';
  final _descCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final types = [
      {'id': 'INONDATION', 'fr': '🔵 Inondation / Fortes pluies', 'rn': '🔵 Imyuzure / Imvura nyinshi'},
      {'id': 'DECHETS', 'fr': '🟡 Déchets plastiques / Pollution', 'rn': '🟡 Ibikoresho vya pulasitike'},
      {'id': 'DEFORESTATION', 'fr': '🟢 Déforestation / Coupe d’arbres', 'rn': '🟢 Gutema amashamba'},
      {'id': 'GLISSEMENT', 'fr': '🟤 Glissement de terrain / Érosion', 'rn': '🟤 Inkorera / Imigaga'},
      {'id': 'FEU', 'fr': '🔴 Feu de brousse', 'rn': '🔴 Umuriro w’ishamba'},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? '⚠️ Ntukegere akaga (umuriro, inkorera canke amazi menshi) kugira ufate isanamu. Banza uje ahantu hatekaniwe.'
                : '⚠️ Sécurité : ne vous approchez jamais d’un feu, d’une pente instable ou d’une zone inondée pour prendre une photo. Signalez depuis un endroit sûr.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'Menyesha akaga k’ibidukikije' : 'SIGNALER UN DANGER ENVIRONNEMENTAL',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1B5E20)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _type,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’akaga' : 'Type de risque',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: types.map((t) => DropdownMenuItem(value: t['id'], child: Text(rn ? t['rn']! : t['fr']!))).toList(),
          onChanged: (v) => setState(() => _type = v ?? _type),
        ),
        const SizedBox(height: 10),
        TextField(
          onChanged: (v) => _location = v.trim().isEmpty ? 'Burundi' : v.trim(),
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri (Intara / Komine)' : 'Localisation (Province / Commune)',
            hintText: 'Ex: Gatumba, Bujumbura Rural...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _urgency,
          decoration: InputDecoration(
            labelText: rn ? 'Urugero rw’akaga' : 'Niveau d’urgence estimé',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'Faible', child: Text('Faible / Gito')),
            DropdownMenuItem(value: 'Moyenne', child: Text('Moyenne / Gisanzwe')),
            DropdownMenuItem(value: 'Élevée', child: Text('Élevée / Gikomeye')),
          ],
          onChanged: (v) => setState(() => _urgency = v ?? _urgency),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro' : 'Description de la situation',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD32F2F),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'RUNGIKA IMENYESHA' : 'ENVOYER LE SIGNALEMENT'),
          onPressed: () {
            if (_descCtrl.text.trim().isEmpty) return;
            final ref = 'INK-2026-00${widget.reports.length + 1}';
            widget.onAddReport(
              EnvReport(
                refId: ref,
                type: _type,
                titleFr: 'Signalement $_type',
                titleRn: 'Imenyesha $_type',
                location: _location,
                urgencyFr: _urgency,
                urgencyRn: _urgency,
                statusFr: 'Nouveau signalement',
                statusRn: 'Gishasha',
                description: _descCtrl.text.trim(),
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _descCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFE8F5E9),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Imenyesha ryawe ryakiriwe! Inomero: $_lastRef'
                    : 'Signalement enregistré (hors-ligne / en attente de vérification). Réf : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class RiskMapListScreen extends StatelessWidget {
  final bool isKirundi;
  final List<EnvReport> reports;

  const RiskMapListScreen({super.key, required this.isKirundi, required this.reports});

  Color _typeColor(String t) {
    if (t == 'INONDATION') return const Color(0xFF0277BD);
    if (t == 'DECHETS') return const Color(0xFFF9A825);
    if (t == 'DEFORESTATION') return const Color(0xFF2E7D32);
    if (t == 'GLISSEMENT') return const Color(0xFF6D4C41);
    if (t == 'FEU') return const Color(0xFFC62828);
    return const Color(0xFF6A1B9A);
  }

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reports.length,
      itemBuilder: (context, i) {
        final r = reports[i];
        final c = _typeColor(r.type);
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(backgroundColor: c, child: const Icon(Icons.location_on, color: Colors.white, size: 18)),
            title: Text('${r.refId} — ${rn ? r.titleRn : r.titleFr}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
            subtitle: Text('📍 ${r.location} · ${r.date}\n${r.description}\n• ${rn ? r.statusRn : r.statusFr}'),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}

class AlertsScreen extends StatelessWidget {
  final bool isKirundi;
  const AlertsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: climateAlertsList.length,
      itemBuilder: (context, i) {
        final a = climateAlertsList[i];
        return Card(
          color: const Color(0xFFE1F5FE),
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? a.titleRn : a.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF01579B))),
                const SizedBox(height: 4),
                Text('📍 ${a.zone} · 📅 ${a.date}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(rn ? a.messageRn : a.messageFr, style: const TextStyle(fontSize: 13.5)),
                const SizedBox(height: 6),
                Text('${rn ? "Isoko" : "Source"} : ${a.source}', style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CampaignsScreen extends StatefulWidget {
  final bool isKirundi;
  const CampaignsScreen({super.key, required this.isKirundi});

  @override
  State<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends State<CampaignsScreen> {
  final Set<String> _joined = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ecoCampaignsList.length,
      itemBuilder: (context, i) {
        final c = ecoCampaignsList[i];
        final isJoined = _joined.contains(c.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? c.categoryRn : c.categoryFr, style: const TextStyle(fontSize: 11, color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text('📍 ${c.location} · 📅 ${c.date}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                if (c.treesTarget > 0) Text('🌳 ${c.treesTarget} ${rn ? "ibiti" : "arbres prévus"}', style: const TextStyle(fontSize: 12.5)),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isJoined ? Colors.grey : const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        if (isJoined) {
                          _joined.remove(c.id);
                        } else {
                          _joined.add(c.id);
                        }
                      });
                    },
                    child: Text(isJoined ? (rn ? 'Wiyandikishije ✓' : 'Inscrit ✓') : (rn ? 'Kwitabira' : 'Participer')),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ClimateAcademyScreen extends StatefulWidget {
  final bool isKirundi;
  const ClimateAcademyScreen({super.key, required this.isKirundi});

  @override
  State<ClimateAcademyScreen> createState() => _ClimateAcademyScreenState();
}

class _ClimateAcademyScreenState extends State<ClimateAcademyScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final progress = _done.length / climateModulesList.length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE8F5E9),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'Ishure ry’ibidukikije' : 'Académie du climat', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                const SizedBox(height: 6),
                Text('${(progress * 100).round()} % — ${_done.length} / ${climateModulesList.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: progress, minHeight: 9, borderRadius: BorderRadius.circular(6)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...climateModulesList.map((m) {
          final isDone = _done.contains(m.number);
          final pts = rn ? m.pointsRn : m.pointsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF2E7D32) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${m.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(rn ? m.titleRn : m.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text(rn ? m.summaryRn : m.summaryFr, style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...pts.map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey : const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isDone) {
                              _done.remove(m.number);
                            } else {
                              _done.add(m.number);
                            }
                          });
                        },
                        child: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme lu')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
