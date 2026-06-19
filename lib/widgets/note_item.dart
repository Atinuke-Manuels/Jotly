import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';

class NoteItem extends StatefulWidget {
  final Note note;
  final bool isDiary;
  final int index;

  const NoteItem({
    required this.note,
    required this.isDiary,
    required this.index,
    super.key,
  });

  @override
  _NoteItemState createState() => _NoteItemState();
}

class _NoteItemState extends State<NoteItem> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = widget.index.isEven
        ? theme.colorScheme.onPrimaryFixed
        : theme.colorScheme.secondary;
    final textColor = widget.index.isEven
        ? theme.textTheme.bodyLarge?.color
        : theme.colorScheme.primary;
    final titleTextColor = widget.index.isEven
        ? theme.textTheme.titleLarge?.color
        : theme.colorScheme.primary;

    // Split content into words
    List<String> words = widget.note.content.split(' ');
    bool shouldTruncate = words.length > 70;

    return Card(
      color: bgColor,
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date & Time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat.yMMMd().format(widget.note.date),
                  style:
                      TextStyle(fontSize: 12, color: theme.colorScheme.primary),
                ),
                Text(
                  DateFormat.jm().format(widget.note.date),
                  style:
                      TextStyle(fontSize: 12, color: theme.colorScheme.primary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Title
            Text(
              widget.note.title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: titleTextColor,
              ),
            ),
            const SizedBox(height: 4),
            // Content with Read More/Show Less
            Text(
              isExpanded || !shouldTruncate
                  ? widget.note.content
                  : '${words.take(70).join(' ')}...',
              style: TextStyle(color: textColor),
            ),
            if (shouldTruncate)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Text(
                      isExpanded ? "Show Less" : "Read More",
                      style: TextStyle(color: theme.colorScheme.primary),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 8),
            // Actions (Edit, Share, Delete)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/edit-note', arguments: {
                      'id': widget.note.id,
                      'title': widget.note.title,
                      'content': widget.note.content,
                      'isDiary': widget.isDiary,
                    });
                  },
                  color: theme.colorScheme.primary,
                ),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    Share.share(
                        '${widget.note.title}\n\n${widget.note.content}');
                  },
                  color: theme.colorScheme.primary,
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    _confirmDelete(context);
                  },
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Note'),
        content: const Text('Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text('Cancel',
                style:
                    TextStyle(color: Theme.of(context).colorScheme.secondary)),
          ),
          TextButton(
            onPressed: () {
              Provider.of<NoteProvider>(context, listen: false)
                  .deleteNote(widget.note.id, widget.isDiary);
              Navigator.of(ctx).pop();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
