import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_palette.dart';

/// Bloque de código con resaltado de sintaxis ligero y botón de copiar.
/// Soporta varios lenguajes simples (python, dart, javascript, json, sql, bash).
class CodeBlock extends StatelessWidget {
  final String code;
  final String language;
  final AppPalette palette;

  const CodeBlock({
    super.key,
    required this.code,
    required this.palette,
    this.language = '',
  });

  @override
  Widget build(BuildContext context) {
    final spans = _highlight(code, language, palette);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: palette.codeBlock,
        border: Border.all(color: palette.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: palette.primary.withValues(alpha: 0.08),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                Text(
                  language.isEmpty ? 'code' : language,
                  style: TextStyle(
                    fontSize: 11,
                    color: palette.secondary,
                    fontFamily: 'monospace',
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: code));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Código copiado'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.copy_rounded,
                        size: 14,
                        color: palette.text.withValues(alpha: 0.6)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    height: 1.6,
                    color: palette.text.withValues(alpha: 0.85),
                  ),
                  children: spans,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<TextSpan> _highlight(String code, String lang, AppPalette p) {
    final keywords = _keywordsFor(lang);
    final keywordColor = p.secondary;
    final stringColor =
        p.isLight ? const Color(0xFFB35900) : const Color(0xFFFFB86C);
    final numberColor =
        p.isLight ? const Color(0xFF008B8B) : const Color(0xFF8BE9FD);
    final commentColor = p.text.withValues(alpha: 0.45);

    final spans = <TextSpan>[];
    final regex = RegExp(
      r'("(?:\\.|[^"\\])*"|' // double-quoted strings
      r"'(?:\\.|[^'\\])*'|" // single-quoted strings
      r'#[^\n]*|' // # comments (python/bash)
      r'//[^\n]*|' // // comments
      r'\b\d+(?:\.\d+)?\b|' // numbers
      r'[a-zA-Z_][a-zA-Z0-9_]*)', // identifiers
    );

    int last = 0;
    for (final m in regex.allMatches(code)) {
      if (m.start > last) {
        spans.add(TextSpan(text: code.substring(last, m.start)));
      }
      final tok = m.group(0)!;
      Color? color;
      if (tok.startsWith('"') || tok.startsWith("'")) {
        color = stringColor;
      } else if (tok.startsWith('#') || tok.startsWith('//')) {
        color = commentColor;
      } else if (RegExp(r'^\d+(?:\.\d+)?$').hasMatch(tok)) {
        color = numberColor;
      } else if (keywords.contains(tok)) {
        color = keywordColor;
      }
      spans.add(TextSpan(
        text: tok,
        style: color != null
            ? TextStyle(color: color, fontWeight: FontWeight.w600)
            : null,
      ));
      last = m.end;
    }
    if (last < code.length) {
      spans.add(TextSpan(text: code.substring(last)));
    }
    return spans;
  }

  static const _common = {
    'true', 'false', 'null', 'return', 'if', 'else', 'for', 'while', 'do',
    'break', 'continue', 'switch', 'case', 'default', 'try', 'catch',
    'finally', 'throw', 'class', 'new', 'this', 'super', 'extends',
    'implements', 'static', 'const', 'final', 'var', 'let', 'function',
    'void', 'int', 'double', 'string', 'bool', 'async', 'await',
  };
  static const _py = {
    ...{'def', 'import', 'from', 'as', 'in', 'not', 'and', 'or', 'is', 'lambda',
        'pass', 'with', 'yield', 'global', 'nonlocal', 'None', 'True', 'False',
        'self', 'print', 'len', 'range', 'list', 'dict', 'set', 'tuple', 'str'},
  };
  static const _sql = {
    'SELECT', 'FROM', 'WHERE', 'JOIN', 'INNER', 'LEFT', 'RIGHT', 'OUTER', 'ON',
    'GROUP', 'BY', 'ORDER', 'INSERT', 'INTO', 'VALUES', 'UPDATE', 'SET',
    'DELETE', 'CREATE', 'TABLE', 'DROP', 'AS', 'AND', 'OR', 'NOT', 'IN',
    'BETWEEN', 'LIKE', 'IS', 'NULL', 'LIMIT', 'COUNT', 'SUM', 'AVG', 'MAX',
    'MIN', 'DISTINCT', 'HAVING'
  };

  Set<String> _keywordsFor(String l) {
    switch (l.toLowerCase()) {
      case 'python':
      case 'py':
        return {..._common, ..._py};
      case 'sql':
        return _sql;
      case 'json':
        return {'true', 'false', 'null'};
      default:
        return _common;
    }
  }
}
