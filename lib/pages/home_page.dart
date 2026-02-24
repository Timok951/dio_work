import 'package:dio_work/models/jetfavorite.dart';
import 'package:flutter/material.dart';
import '../services/jet_service.dart';
import 'package:hive/hive.dart';
import 'favorite_page.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Box<JetFavorite> _jetBox = Hive.box("Jets");
  final _jetService = JetService();

  List<String> _jets = [];
  bool _isLoading = false;

  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadJets("Gulfstream");
  }

  void saveJet(String jetName) {
    _jetBox.add(JetFavorite(name: jetName));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$jetName added to favorites")),
    );
  }

  Future<void> _loadJets(String model) async {
    setState(() => _isLoading = true);

    final jets = await _jetService.fetchJets(model);

    setState(() {
      _jets = jets;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  title: const Text("Jets Search"),
  actions: [
    IconButton(
      icon: const Icon(Icons.favorite),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const FavoritesPage(),
          ),
        );
      },
    ),
  ],
),      body: Padding(
        padding: const EdgeInsets.all(12),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: "Enter jet model",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => _loadJets(_controller.text),
                    child: const Text("Search model"),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _jets.length,
                      itemBuilder: (context, index) {
                        final jetName = _jets[index];

                        return Card(
                          child: ListTile(
                            leading:
                                const Icon(Icons.airplanemode_active),
                            title: Text(jetName),
                            subtitle: const Text("Jet"),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.favorite_border,
                                color: Colors.red,
                              ),
                              onPressed: () => saveJet(jetName),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}