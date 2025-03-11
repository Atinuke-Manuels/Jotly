// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import '../models/note.dart';
// import '../providers/note_provider.dart';
//
// class NoteItem extends StatelessWidget {
//   final Note note;
//   final bool isDiary;
//   final int index; // Index to determine the color
//
//   NoteItem({
//     required this.note,
//     required this.isDiary,
//     required this.index, // Initialize index
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     // Alternating colors based on index
//     final bgColor = index.isEven ? Color(0xFFE2DAF1) : Color(0xFFF3EFEF); // Light shades of purple
//
//     return Card(
//       color: bgColor, // Set the background color
//       elevation: 4, // Added elevation for a subtle shadow effect
//       margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12.0), // Rounded corners
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   DateFormat.yMMMd().format(note.date),
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: Color(0xFF7A288A), // Matching the purple theme
//                   ),
//                 ),
//                 Text(
//                   DateFormat.jm().format(note.date),
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: Color(0xFF7A288A), // Matching the purple theme
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             Text(
//               note.title,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF3C0E60), // A darker shade of purple for title
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               note.content,
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Color(0xFF3C0E60), // A darker shade of purple for content
//               ),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.edit),
//                   onPressed: () {
//                     // Navigate to the detail screen for editing
//                     Navigator.of(context).pushNamed('/edit-note', arguments: {
//                       'id': note.id,
//                       'title': note.title,
//                       'content': note.content,
//                       'isDiary': isDiary,
//                     });
//                   },
//                   color: Color(0xFF9C27B0), // A lighter shade of purple
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.delete),
//                   onPressed: () {
//                     _confirmDelete(context);
//                   },
//                   color: Colors.red, // Red color for delete action
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _confirmDelete(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text(
//           'Delete Note',
//           style: TextStyle(
//             color: Color(0xFF7A288A), // Matching the purple theme
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         content: const Text(
//           'Are you sure you want to delete this note?',
//           style: TextStyle(color: Color(0xFF3C0E60)),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(ctx).pop(); // Close the dialog without deleting
//             },
//             child: Text(
//               'Cancel',
//               style: TextStyle(color: Color(0xFF9C27B0)), // Matching the lighter purple theme
//             ),
//           ),
//           TextButton(
//             onPressed: () {
//               Provider.of<NoteProvider>(context, listen: false).deleteNote(note.id, isDiary);
//               Navigator.of(ctx).pop(); // Close the dialog after deleting
//             },
//             child: const Text(
//               'Delete',
//               style: TextStyle(color: Colors.red), // Red color for delete action
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';

class NoteItem extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = index.isEven
        ? theme.colorScheme.onPrimaryFixed // ~27% opacity - more visible
        : theme.colorScheme.secondary; // Using tertiary color for better contrast
        final textColor = index.isEven ? theme.textTheme.bodyLarge?.color : theme.colorScheme.primary;
        final titleTextColor = index.isEven ? theme.textTheme.titleLarge?.color : theme.colorScheme.primary;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat.yMMMd().format(note.date),
                  style: TextStyle(fontSize: 12, color: theme.colorScheme.primary),
                ),
                Text(
                  DateFormat.jm().format(note.date),
                  style: TextStyle(fontSize: 12, color: theme.colorScheme.primary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              note.title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: titleTextColor),
            ),
            const SizedBox(height: 4),
            Text(
              note.content,
              style: TextStyle(color: textColor),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/edit-note', arguments: {
                      'id': note.id,
                      'title': note.title,
                      'content': note.content,
                      'isDiary': isDiary,
                    });
                  },
                  color: theme.colorScheme.primary,
                ),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    Share.share('${note.title}\n\n${note.content}');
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
            child: Text('Cancel', style: TextStyle(color: Theme.of(context).colorScheme.secondary)),
          ),
          TextButton(
            onPressed: () {
              Provider.of<NoteProvider>(context, listen: false).deleteNote(note.id, isDiary);
              Navigator.of(ctx).pop();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}