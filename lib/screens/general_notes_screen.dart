import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../widgets/note_item.dart';

class GeneralNotesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final noteProvider = Provider.of<NoteProvider>(context);
    final generalNotes = noteProvider.generalNotes;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'General Notes',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF7A288A), // A deep, rich purple
        elevation: 0,
        leading: GestureDetector(
            onTap: (){Navigator.pop(context);},
            child: const Icon(Icons.arrow_back, color: Colors.white,))
      ),
      body: ListView.builder(
        itemCount: generalNotes.length,
        itemBuilder: (ctx, index) {
          // Pass the index to the NoteItem widget
          return NoteItem(
            note: generalNotes[index],
            isDiary: false,
            index: index, // Index is used to alternate colors
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/note-detail', arguments: {'isDiary': false});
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
