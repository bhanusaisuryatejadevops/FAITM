String readableDate(DateTime? dt) {
  if (dt == null) return 'No date';
  return '\${dt.day}/\${dt.month}/\${dt.year}';
}
