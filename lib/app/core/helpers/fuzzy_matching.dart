class FuzzyMatching {
  bool fuzzyMatch(String a, String b) {
    a = normalize(a);
    b = normalize(b);

    if (a.isEmpty || b.isEmpty) return false;

    // Igualdade direta
    if (a == b) return true;

    final tokensA = a.split(' ');
    final tokensB = b.split(' ');

    for (final tA in tokensA) {
      for (final tB in tokensB) {
        // Ignora tokens muito pequenos
        if (tA.length < 3 || tB.length < 3) continue;

        // Match exato
        if (tA == tB) return true;

        // Prefixo com tamanho mínimo
        if (_safeStartsWith(tA, tB)) return true;
      }
    }

    return false;
  }

  bool _safeStartsWith(String a, String b) {
    final minLength = 3;
    if (a.length < minLength || b.length < minLength) return false;

    return a.startsWith(b) || b.startsWith(a);
  }
}

String normalize(String valor) {
  return valor
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
//class FuzzyMatching {
//   bool fuzzyMatch(String a, String b, {
//     double minSimilarity = 0.7,
//     bool checkContains = true,
//     bool checkStartsWith = true,
//   }) {
//     a = normalize(a);
//     b = normalize(b);
//
//     // Igualdade exata
//     if (a == b) return true;
//
//     // Evitar matches muito curtos
//     if (b.length < 3 || a.length < 3) {
//       return false;
//     }
//
//     // StartsWith apenas se significativo
//     if (checkStartsWith && b.length >= 3) {
//       if (a.startsWith(b) || b.startsWith(a)) {
//         return true;
//       }
//     }
//
//     // Contains com verificação de contexto
//     if (checkContains && b.length >= 4) {
//       if (a.contains(b) && b.length > a.length * 0.5) {
//         return true;
//       }
//       if (b.contains(a) && a.length > b.length * 0.5) {
//         return true;
//       }
//     }
//
//     // Token matching mais restrito
//     final tokensA = a.split(' ');
//     final tokensB = b.split(' ');
//
//     // Se ambos têm múltiplos tokens, exigir mais correspondências
//     if (tokensA.length > 1 || tokensB.length > 1) {
//       int matches = 0;
//       for (final tA in tokensA) {
//         for (final tB in tokensB) {
//           if (tA.length >= 3 && tB.length >= 3) {
//             if (tA == tB) matches++;
//             else if (tA.startsWith(tB) || tB.startsWith(tA)) matches++;
//           }
//         }
//       }
//       // Exigir pelo menos 1 match para frases curtas, 2 para longas
//       final requiredMatches = max(1, min(tokensA.length, tokensB.length) ~/ 2);
//       return matches >= requiredMatches;
//     }
//
//     // Similaridade para strings simples
//     return calculateSimpleSimilarity(a, b) >= minSimilarity;
//   }
//
//   double calculateSimpleSimilarity(String a, String b) {
//     // Implementação simples de similaridade
//     int matches = 0;
//     final minLength = min(a.length, b.length);
//
//     for (int i = 0; i < minLength; i++) {
//       if (a[i] == b[i]) matches++;
//     }
//
//     return matches / max(a.length, b.length);
//   }
// }