Map<String, dynamic> seg({String kind = 'work', int s = 10, Map<String, dynamic> extra = const {}}) =>
    {'kind': kind, 'duration_s': s, ...extra};

Map<String, dynamic> block(List<Map<String, dynamic>> segments, {int? repeat, int? rest}) => {
      'title': 'B',
      'repeat': ?repeat,
      'rest_between_s': ?rest,
      'segments': segments,
    };

Map<String, dynamic> workout(List<Map<String, dynamic>> blocks) =>
    {'version': 1, 'id': 'w', 'title': 'W', 'level': 'advanced', 'blocks': blocks};
