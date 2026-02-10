# Catalan normalization scripts

Scripts per normalitzar caracters catalans a ASCII (baixant a minúscules).

## Scripts
- `scripts/normalize_catalan.rb`
- `scripts/normalize_catalan.py`

## Ús
### Ruby
```bash
./scripts/normalize_catalan.rb "L'Èxit del Lluçanès"
# l-exit del llucanes
```

### Python
```bash
./scripts/normalize_catalan.py "L'Èxit del Lluçanès"
# l-exit del llucanes
```

### STDIN
```bash
echo "Sant Martí" | ./scripts/normalize_catalan.rb
```
