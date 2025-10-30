import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';

class AIAssistantScreen extends ConsumerStatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  ConsumerState<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends ConsumerState<AIAssistantScreen> {
  bool recording = false;
  final _controller = TextEditingController();
  List<String> messages = [];

  @override
  Widget build(BuildContext context) {
    final ai = ref.read(aiServiceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('FAITM Assistant')),
      body: Column(
        children: [
          const Padding(padding: EdgeInsets.all(12), child: Text('Welcome to FAITM — speak or type your request')),
          Expanded(child: ListView.builder(itemCount: messages.length, itemBuilder: (ctx, i) => ListTile(title: Text(messages[i])))),
          Row(children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.attach_file)),
            Expanded(child: TextField(controller: _controller, decoration: const InputDecoration(hintText: 'Ask FAITM...'))),
            IconButton(onPressed: () async {
              final text = _controller.text.trim();
              if (text.isEmpty) return;
              setState(() => messages.add('You: \$text'));
              _controller.clear();
              final resp = await ai.sendMessage(text);
              setState(() => messages.add('FAITM: \$resp'));
            }, icon: const Icon(Icons.send)),
            IconButton(onPressed: () => setState(() => messages.clear()), icon: const Icon(Icons.delete_forever)),
          ])
        ],
      ),
    );
  }
}
