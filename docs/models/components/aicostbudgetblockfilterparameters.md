# AICostBudgetBlockFilterParameters

Filters on the blocks' budgets. Every filter must match, and a bare value means `eq`.

- `budget.id`: `eq`, `neq`, and `oeq`.

Any other filter key fails with `400`. UUIDs compare case-insensitively.


## Fields

| Field                                                                     | Type                                                                      | Required                                                                  | Description                                                               |
| ------------------------------------------------------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| `BudgetID`                                                                | [*components.UUIDFieldFilter](../../models/components/uuidfieldfilter.md) | :heavy_minus_sign:                                                        | Filter using **one** of the following operators: `eq`, `oeq`, `neq`       |