# AICostBudgetEffectiveFiniteLimit

A finite effective limit, in the form of a `set` override, and the spend left under it.


## Fields

| Field                                                                                    | Type                                                                                     | Required                                                                                 | Description                                                                              |
| ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| `Effect`                                                                                 | [components.Effect](../../models/components/effect.md)                                   | :heavy_check_mark:                                                                       | Always `set` for a finite effective limit.                                               |
| `Limit`                                                                                  | [components.Limit](../../models/components/limit.md)                                     | :heavy_check_mark:                                                                       | The effective limit, with every applicable override combined.                            |
| `Remaining`                                                                              | [components.AICostMoney](../../models/components/aicostmoney.md)                         | :heavy_check_mark:                                                                       | `limit` minus the balance's `consumed`. Negative once spend exceeds the effective limit. |