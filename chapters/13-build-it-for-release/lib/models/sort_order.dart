enum SortOrder {
  added('Date added'),
  name('Name'),
  streak('Longest streak');

  const SortOrder(this.label);

  final String label;
}
