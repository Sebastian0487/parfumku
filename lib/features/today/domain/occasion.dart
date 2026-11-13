enum Occasion {
  kerja('Kerja'),
  santai('Santai'),
  kencan('Kencan'),
  malam('Malam');

  const Occasion(this.label);
  final String label;

  static Occasion fromName(String name) =>
      Occasion.values.firstWhere((o) => o.name == name);
}
