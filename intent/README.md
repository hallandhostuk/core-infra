# Intent home

Each change gets a folder:

```
intent/<yyyy-mm-dd>-<slug>/
  intent.md
  spec.md      # after intent is accepted
  plan.md      # after spec is accepted
```

Templates live in `templates/`. The product owner watches this directory.

Status values: `draft` → `accepted` | `closed` (intent); `ready for review` → `accepted` (spec/plan).

Do not implement from a draft spec.
