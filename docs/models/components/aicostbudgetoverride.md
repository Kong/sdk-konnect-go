# AICostBudgetOverride

An override changes one limit budget's limit for the requests it covers, while its validity holds. The budget keeps counting the same spend, and other budgets keep their limits.

`effect` tells the kinds apart, and selects the money field: `amount` for `add` and `limit` for `set`. The field the effect excludes is `null`.


## Supported Types

### AICostAddBudgetOverride

```go
aiCostBudgetOverride := components.CreateAICostBudgetOverrideAdd(components.AICostAddBudgetOverride{/* values here */})
```

### AICostSetBudgetOverride

```go
aiCostBudgetOverride := components.CreateAICostBudgetOverrideSet(components.AICostSetBudgetOverride{/* values here */})
```

### AICostUnlimitedBudgetOverride

```go
aiCostBudgetOverride := components.CreateAICostBudgetOverrideUnlimited(components.AICostUnlimitedBudgetOverride{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetOverride.Type {
	case components.AICostBudgetOverrideTypeAdd:
		// aiCostBudgetOverride.AICostAddBudgetOverride is populated
	case components.AICostBudgetOverrideTypeSet:
		// aiCostBudgetOverride.AICostSetBudgetOverride is populated
	case components.AICostBudgetOverrideTypeUnlimited:
		// aiCostBudgetOverride.AICostUnlimitedBudgetOverride is populated
}
```
