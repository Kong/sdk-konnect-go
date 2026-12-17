# AICostBudgetBalanceFilterParameters

Filters on the balances' fields. Every filter must match, and a bare value means `eq`.

- `budget.id`: `eq`, `neq`, and `oeq`.
- `scope.subject`, `scope.group`, and `scope.team`: `eq` and `oeq`, with complete typed references. A subject is `principal/{uuid}`, `consumer/{uuid}`, or `oidc/{sub}`. A group is `principal/{uuid}`, `consumer_group/{uuid}`, or `oidc/{group}`. A team is `principal/{uuid}`. `{uuid}` is never the nil UUID. A Kong Identity group goes under `scope.group`, and a Kong Identity team under `scope.team`. A budget matches in either case:
  - A branch of its scope names a listed reference in a `subject`, `group`, or `team` predicate with `eq` or `in`.
  - A listed reference is one of its derived values. A subject matches a budget whose `each` is `subject` or `subject_id`. A group matches one whose `each` is `group`, and a team one whose `each` is `team`.

  A pooled budget whose scope names no subject, group, or team, such as an organization-wide budget, never matches. `oeq` can't list a reference that contains a comma.

When `scope.subject`, `scope.group`, or `scope.team` matches a budget through a listed derived value, the budget lists only the balances of the listed values it admits. A listed value without usage gets a balance with zero spend. Every other matching budget lists all its balances.

Any other filter key fails with `400`. UUIDs compare case-insensitively.


## Fields

| Field                                                                                           | Type                                                                                            | Required                                                                                        | Description                                                                                     |
| ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| `BudgetID`                                                                                      | [*components.UUIDFieldFilter](../../models/components/uuidfieldfilter.md)                       | :heavy_minus_sign:                                                                              | Filter using **one** of the following operators: `eq`, `oeq`, `neq`                             |
| `ScopeSubject`                                                                                  | [*components.AICostReferenceFieldFilter](../../models/components/aicostreferencefieldfilter.md) | :heavy_minus_sign:                                                                              | Filter using **one** of the following operators: `eq`, `oeq`                                    |
| `ScopeGroup`                                                                                    | [*components.AICostReferenceFieldFilter](../../models/components/aicostreferencefieldfilter.md) | :heavy_minus_sign:                                                                              | Filter using **one** of the following operators: `eq`, `oeq`                                    |
| `ScopeTeam`                                                                                     | [*components.AICostReferenceFieldFilter](../../models/components/aicostreferencefieldfilter.md) | :heavy_minus_sign:                                                                              | Filter using **one** of the following operators: `eq`, `oeq`                                    |