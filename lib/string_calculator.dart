class StringCalculator {
  int add(String input) {
    if (input.isEmpty) {
      return 0;
    }

    final ParsedInput parsed = _parseInput(input);
    final List<int> numbers = _splitToInts(
      parsed.numbersPart,
      parsed.delimiters,
    );

    final List<int> negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw ArgumentError(
        'negative numbers not allowed ${negatives.join(',')}',
      );
    }

    return numbers.fold(0, (sum, n) => sum + n);
  }

  ParsedInput _parseInput(String input) {
    if (input.startsWith('//')) {
      final int newlineIndex = input.indexOf('\n');
      if (newlineIndex == -1) {
        return ParsedInput(numbersPart: '', delimiters: [',']);
      }

      final String header = input.substring(2, newlineIndex);
      final String numbersPart = input.substring(newlineIndex + 1);

      if (header.startsWith('[') && header.endsWith(']')) {
        final String delimiter = header.substring(1, header.length - 1);
        return ParsedInput(
          numbersPart: numbersPart,
          delimiters: [delimiter, '\n'],
        );
      }

      return ParsedInput(numbersPart: numbersPart, delimiters: [header, '\n']);
    }

    return ParsedInput(numbersPart: input, delimiters: [',', '\n']);
  }

  List<int> _splitToInts(String numbersPart, List<String> delimiters) {
    if (numbersPart.isEmpty) {
      return <int>[];
    }

    final String pattern = delimiters.map(RegExp.escape).join('|');
    final RegExp splitter = RegExp(pattern);

    return numbersPart
        .split(splitter)
        .where((s) => s.isNotEmpty)
        .map((s) => int.parse(s))
        .toList();
  }
}

class ParsedInput {
  ParsedInput({required this.numbersPart, required this.delimiters});
  final String numbersPart;
  final List<String> delimiters;
}
