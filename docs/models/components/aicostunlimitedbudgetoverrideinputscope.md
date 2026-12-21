# AICostUnlimitedBudgetOverrideInputScope

The requests the override covers. A request must match both the budget's scope and the override's.

Send `{"filters": []}` for everyone in the budget.


## Fields

| Field                                                                                                                                                      | Type                                                                                                                                                       | Required                                                                                                                                                   | Description                                                                                                                                                |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Filters`                                                                                                                                                  | [][components.AICostBudgetOverrideScopePredicate](../../models/components/aicostbudgetoverridescopepredicate.md)                                           | :heavy_check_mark:                                                                                                                                         | The predicates that select the requests the override covers, within the budget's scope. An empty list covers everyone in the budget.<br/><br/>At most 1 predicate. |