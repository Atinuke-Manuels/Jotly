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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Diary',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF7A288A), // A deep, rich purple
        elevation: 0,
          leading: GestureDetector(
              onTap: (){Navigator.pop(context);},
              child: const Icon(Icons.arrow_back, color: Colors.white,))
      ),
      body: ListView.builder(
        itemCount: diaryNotes.length,
        itemBuilder: (ctx, index) {
          // Pass the index to the NoteItem widget
          return NoteItem(
            note: diaryNotes[index],
            isDiary: true,  // Explicitly mark these notes as diary entries
            index: index,    // Index is used to alternate colors
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => NoteDetailScreen(),
              settings: RouteSettings(arguments: {'isDiary': true}),  // Pass the isDiary argument
            ),
          );
        },
        child: Icon(
          Icons.add,
          size: 30,
          color: Colors.white,
        ),
        backgroundColor: Color(0xFF9C27B0), // A deep, rich pink
        elevation: 10,
      ),
    );
  }
}
