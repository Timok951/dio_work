import 'package:flutter/material.dart';
import '../services/jet_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _jetService = JetService();
  List<String> _jets = [];
  bool _isLoading = false;

  final TextEditingController _controller = TextEditingController();

  @override
  void initState(){
    super.initState();
    _loadJets("Gulfstream");
  }
  Future<void> _loadJets(String model) async {
    setState(() => _isLoading = true);
    final jets  = await _jetService.fetchJets(model);
    setState(() {
      _jets = jets;
      _isLoading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
      ? const Center(
          child: CircularProgressIndicator(),
      ): Column(
        children: [
          TextField(
            controller: _controller,
          ),
          ElevatedButton(
            onPressed: (){
              _loadJets(_controller.text);
            }, 
            child: 
            Text("Search model")),
          Container(
            height: 200,
            child: ListView.builder(
              itemCount: _jets.length,
              itemBuilder: (context ,index) {
                return ListTile(
                  title: Text(_jets[index]),
                  subtitle: const Text('Jet'),
                  leading: const Icon(Icons.airplanemode_active),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}