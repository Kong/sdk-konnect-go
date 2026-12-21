# ~~OutrankedBy~~

Always `null`. No budget outranks another, because blocking ignores budget priority. Deprecated: the member will be removed with `priority`.

> :warning: **DEPRECATED**: This will be removed in a future release, please migrate away from it as soon as possible.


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
