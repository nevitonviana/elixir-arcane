class FuzzyMatching{
  bool fuzzyMatch(String a, String b) {
    a = normalize(a);
    b = normalize(b);

    // Igualdade direta
    if (a == b) return true;

    // Uma palavra contém a outra
    if (a.contains(b) || b.contains(a)) return true;

    // Começa igual (ex: "lim" → "limão")
    if (a.startsWith(b) || b.startsWith(a)) return true;

    // Termina igual (ex: "vod" → "vodka")
    if (a.endsWith(b) || b.endsWith(a)) return true;

    // Match por tokens (ex: "suco limao" vs "limao")
    final tokensA = a.split(' ');
    final tokensB = b.split(' ');

    // Se qualquer token bater, aceita
    for (final tA in tokensA) {
      for (final tB in tokensB) {
        if (tA == tB) return true;
        if (tA.startsWith(tB) || tB.startsWith(tA)) return true;
        if (tA.contains(tB) || tB.contains(tA)) return true;
      }
    }

    return false;
  }

}

String normalize(String valor) {
  return valor
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
