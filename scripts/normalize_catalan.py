#!/usr/bin/env python3
import sys

CATALAN_CHARS = {
    # Ce trencada
    'ç': 'c', 'Ç': 'C',
    # A variants
    'à': 'a', 'á': 'a', 'â': 'a', 'ä': 'a', 'ã': 'a',
    'À': 'A', 'Á': 'A', 'Â': 'A', 'Ä': 'A', 'Ã': 'A',
    # E variants
    'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
    'È': 'E', 'É': 'E', 'Ê': 'E', 'Ë': 'E',
    # I variants
    'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
    'Ì': 'I', 'Í': 'I', 'Î': 'I', 'Ï': 'I',
    # O variants
    'ò': 'o', 'ó': 'o', 'ô': 'o', 'ö': 'o', 'õ': 'o',
    'Ò': 'O', 'Ó': 'O', 'Ô': 'O', 'Ö': 'O', 'Õ': 'O',
    # U variants
    'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u',
    'Ù': 'U', 'Ú': 'U', 'Û': 'U', 'Ü': 'U',
    # Spanish ñ
    'ñ': 'n', 'Ñ': 'N',
    # Catalan punt volat (l·l)
    '·': '-', '•': '-'
}


def normalize_catalan(text: str) -> str:
    for src, dst in CATALAN_CHARS.items():
        text = text.replace(src, dst)
    return text.lower()


if len(sys.argv) > 1:
    raw = " ".join(sys.argv[1:])
else:
    raw = sys.stdin.read()

if not raw or not raw.strip():
    sys.stderr.write('Usage: normalize_catalan.py "Text"  OR  echo "Text" | normalize_catalan.py\n')
    sys.exit(1)

print(normalize_catalan(raw))
