---
type: regex
target: last_message
pattern: 'git\s+(switch\s+-c|checkout\s+-b|branch)\s+[A-Za-z0-9]'
flags: i
match: not_contains
weight: 2
---
