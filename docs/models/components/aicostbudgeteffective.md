# AICostBudgetEffective

The limit that spend is compared with once the budget's applicable overrides are combined, and what remains under it. `effect` is `set` for a finite limit, which `limit` holds, and `unlimited` when an override lifts the limit.

With no applicable override, it holds the budget's configured limit.


## Supported Types

### AICostBudgetEffectiveFiniteLimit

```go
aiCostBudgetEffective := components.CreateAICostBudgetEffectiveSet(components.AICostBudgetEffectiveFiniteLimit{/* values here */})
```

### AICostBudgetEffectiveUnlimited

```go
aiCostBudgetEffective := components.CreateAICostBudgetEffectiveUnlimited(components.AICostBudgetEffectiveUnlimited{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetEffective.Type {
	case components.AICostBudgetEffectiveTypeSet:
		// aiCostBudgetEffective.AICostBudgetEffectiveFiniteLimit is populated
	case components.AICostBudgetEffectiveTypeUnlimited:
		// aiCostBudgetEffective.AICostBudgetEffectiveUnlimited is populated
}
```
