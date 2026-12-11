library;

import 'build.dart';
import 'library.dart';

typedef Shot = ({String token, String name, List<String> angles, String lengthS});

/// One entry per item that misses a clip, with the angles still to record.
List<Shot> shotList(Library library) => [
  for (final i in library.items)
    if (clipAngles.any((a) => !i.clips.containsKey(a)))
      (
        token: i.token,
        name: i.name,
        angles: [
          for (final a in clipAngles)
            if (!i.clips.containsKey(a)) a,
        ],
        lengthS: '5-10',
      ),
];
