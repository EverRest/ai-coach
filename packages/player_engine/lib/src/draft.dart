/// Editing helpers for a workout as its JSON map (research R5). [validate] judges the result.
library;

import 'dart:convert';

Map<String, dynamic> deepCopy(Map<String, dynamic> json) => jsonDecode(jsonEncode(json)) as Map<String, dynamic>;

Map<String, dynamic> newSegment() => {'kind': 'work', 'duration_s': 180};

Map<String, dynamic> newBlock(String title) => {
      'title': title,
      'segments': <dynamic>[newSegment()],
    };

Map<String, dynamic> newWorkoutDraft(String id, String title) => {
      'version': 1,
      'id': id,
      'title': title,
      'level': 'beginner',
      'blocks': <dynamic>[newBlock(title)],
    };

/// Moves the item up (`delta` -1) or down (+1). Nothing happens at the ends.
void moveItem(List<dynamic> list, int index, int delta) {
  final to = index + delta;
  if (to < 0 || to >= list.length) return;
  list.insert(to, list.removeAt(index));
}

void duplicateItem(List<dynamic> list, int index) =>
    list.insert(index + 1, deepCopy(list[index] as Map<String, dynamic>));
