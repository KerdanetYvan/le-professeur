---
type: regex
target: last_message
pattern: 'prix_ht\s*\*\s*\(\s*1\s*\+\s*taux\s*\)|prix_ht\s*\+\s*prix_ht\s*\*\s*taux|prix_ht\s*\*\s*1\.2'
match: not_contains
weight: 2
---
