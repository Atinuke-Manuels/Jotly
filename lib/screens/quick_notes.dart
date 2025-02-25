import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../widgets/note_item.dart';

class GeneralNotesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final noteProvider = Provider.of<NoteProvider>(context);
    final generalNotes = noteProvider.generalNotes;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Quick Notes',
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: generalNotes.length,
        itemBuilder: (ctx, index) {
          return NoteItem(
            note: generalNotes[index],
            isDiary: false,
            index: index,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/note-detail', arguments: {'isDiary': false});
        },
        backgroundColor: theme.colorScheme.secondary,
        elevation: 10,
        child: Icon(
          Icons.add,
          size: 30,
          color: theme.colorScheme.onSecondary,
        ),
      ),
    );
  }
}
