import 'package:flutter/material.dart';
import 'package:smart_note_app/models/note.dart';
import 'package:smart_note_app/widgets/empty_list_widget.dart';
import 'package:smart_note_app/widgets/note_item_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final notes = [
      Note(
        id: '1',
        title: 'Fed',
        content: 'Fdfd',
        createdAt: DateTime.now(),
        color: const Color(0xFFDCEDC8),
      )
    ];
    final count = notes.length;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mes Notes',
                        style: TextStyle(
                          fontSize: 32,
                          color: Color(0xFF1A1A2E),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        notes.isEmpty ? 'Aucune note' : '$count Notes',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF6C63FF).withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon:
                          const Icon(Icons.add, color: Colors.white, size: 28),
                    ),
                  ),
                ],
              ),
            ),
            Visibility(
              visible: !notes.isEmpty,
              replacement: const EmptyListWidget(),
              child: Expanded(
                child: ListView.separated(
                  itemBuilder: (context, i) {
                    return NoteItemCard(
                      note: notes[i],
                    );
                  },
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 2,
                  ),
                  itemCount: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
