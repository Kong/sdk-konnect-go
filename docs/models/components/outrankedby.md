# OutrankedBy

The higher-priority budget that outranks this one when `reason` is `outranked`, and `null` otherwise.


## Supported Types

### AICostBudgetReference

```go
outrankedBy := components.CreateOutrankedByAICostBudgetReference(components.AICostBudgetReference{/* values here */})
```

### 

```go
outrankedBy := components.CreateOutrankedByStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch outrankedBy.Type {
	case components.OutrankedByTypeAICostBudgetReference:
		// outrankedBy.AICostBudgetReference is populated
	case components.OutrankedByTypeStr:
		// outrankedBy.Str is populated
}
```
