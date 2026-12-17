# ListCostBudgetBalancesEffective

The limit that applies to this spend once the overrides that apply to it are combined, and the spend left under it. The overrides that apply are those for everyone in the budget and, for a derived budget, those for its `value`. The budget's `limit` keeps the configured limit.

`null` when the overrides that apply depend on the identity of each request, such as an override for one group on a budget with `each` set to `subject`.


## Supported Types

### AICostBudgetEffective

```go
listCostBudgetBalancesEffective := operations.CreateListCostBudgetBalancesEffectiveAICostBudgetEffective(components.AICostBudgetEffective{/* values here */})
```

### 

```go
listCostBudgetBalancesEffective := operations.CreateListCostBudgetBalancesEffectiveStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch listCostBudgetBalancesEffective.Type {
	case operations.ListCostBudgetBalancesEffectiveTypeAICostBudgetEffective:
		// listCostBudgetBalancesEffective.AICostBudgetEffective is populated
	case operations.ListCostBudgetBalancesEffectiveTypeStr:
		// listCostBudgetBalancesEffective.Str is populated
}
```
