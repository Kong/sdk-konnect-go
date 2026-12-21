# ListCostBudgetBlocksBudget

The limit budget that is a block: a reference by default, or the full budget when the request sends `expand=budget`.


## Supported Types

### AICostLimitBudget

```go
listCostBudgetBlocksBudget := operations.CreateListCostBudgetBlocksBudgetAICostLimitBudget(components.AICostLimitBudget{/* values here */})
```

### AICostBudgetReference

```go
listCostBudgetBlocksBudget := operations.CreateListCostBudgetBlocksBudgetAICostBudgetReference(components.AICostBudgetReference{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch listCostBudgetBlocksBudget.Type {
	case operations.ListCostBudgetBlocksBudgetTypeAICostLimitBudget:
		// listCostBudgetBlocksBudget.AICostLimitBudget is populated
	case operations.ListCostBudgetBlocksBudgetTypeAICostBudgetReference:
		// listCostBudgetBlocksBudget.AICostBudgetReference is populated
}
```
