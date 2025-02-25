import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../widgets/note_item.dart';
import 'note_detail_screen.dart';

class DiaryScreen extends StatelessWidget {
  const DiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final noteProvider = Provider.of<NoteProvider>(context);
    final diaryNotes = noteProvider.diaryNotes;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Journal'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: diaryNotes.length,
        itemBuilder: (ctx, index) {
          return NoteItem(
            note: diaryNotes[index],
            isDiary: true,
            index: index,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const NoteDetailScreen(),
              settings: const RouteSettings(arguments: {'isDiary': true}),
            ),
          );
        },
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}

