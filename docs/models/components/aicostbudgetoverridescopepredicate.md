# AICostBudgetOverrideScopePredicate

A condition on the subject, a group, or a team of a request. `op` selects one reference with `eq` or several with `in`.


## Supported Types

### AICostBudgetOverrideScopeValuePredicate

```go
aiCostBudgetOverrideScopePredicate := components.CreateAICostBudgetOverrideScopePredicateEq(components.AICostBudgetOverrideScopeValuePredicate{/* values here */})
```

### AICostBudgetOverrideScopeValueListPredicate

```go
aiCostBudgetOverrideScopePredicate := components.CreateAICostBudgetOverrideScopePredicateIn(components.AICostBudgetOverrideScopeValueListPredicate{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetOverrideScopePredicate.Type {
	case components.AICostBudgetOverrideScopePredicateTypeEq:
		// aiCostBudgetOverrideScopePredicate.AICostBudgetOverrideScopeValuePredicate is populated
	case components.AICostBudgetOverrideScopePredicateTypeIn:
		// aiCostBudgetOverrideScopePredicate.AICostBudgetOverrideScopeValueListPredicate is populated
}
```
