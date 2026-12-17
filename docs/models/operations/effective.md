# Effective

The limit that applies to the budget's spend once the overrides that apply to all of it are combined, and the spend left under it. The balance's `limit` and `remaining` keep the configured limit.

`null` when the overrides that apply depend on the identity of each request, such as an override for one group on a budget without `each`.


## Supported Types

### AICostBudgetEffective

```go
effective := operations.CreateEffectiveAICostBudgetEffective(components.AICostBudgetEffective{/* values here */})
```

### 

```go
effective := operations.CreateEffectiveStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch effective.Type {
	case operations.EffectiveTypeAICostBudgetEffective:
		// effective.AICostBudgetEffective is populated
	case operations.EffectiveTypeStr:
		// effective.Str is populated
}
```
