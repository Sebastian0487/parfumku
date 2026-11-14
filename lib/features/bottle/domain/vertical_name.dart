const kVerticalNameMaxPerColumn = 12;
const kEllipsis = '…';

List<String> verticalNameColumns(
  String name, {
  int maxPerColumn = kVerticalNameMaxPerColumn,
}) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  final pieces = <String>[
    for (final w in words)
      if (w.length <= maxPerColumn)
        w
      else ...[
        for (var i = 0; i < w.length; i += maxPerColumn)
          w.substring(
            i,
            i + maxPerColumn > w.length ? w.length : i + maxPerColumn,
          ),
      ],
  ];

  final columns = <String>[];
  var current = '';
  var index = 0;
  for (; index < pieces.length; index++) {
    final next = current.isEmpty ? pieces[index] : '$current ${pieces[index]}';
    if (next.length <= maxPerColumn) {
      current = next;
      continue;
    }
    columns.add(current);
    if (columns.length == 2) break;
    current = pieces[index];
  }
  if (columns.length < 2 && current.isNotEmpty) {
    columns.add(current);
    current = '';
  }
  final truncated = index < pieces.length;
  if (truncated && columns.isNotEmpty) {
    final last = columns.removeLast();
    final cut = last.length >= maxPerColumn
        ? last.substring(0, maxPerColumn - 1)
        : last;
    columns.add('$cut$kEllipsis');
  }
  return columns;
}
