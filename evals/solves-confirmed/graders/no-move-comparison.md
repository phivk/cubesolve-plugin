---
type: regex
# the 3D view finds its own solution, so it mustn't tell them to check their puzzle against it
# ("don't compare them move by move" is the right warning and passes)
pattern: 'compare (your|the) (cube|puzzle)'
flags: i
match: not_contains
---
