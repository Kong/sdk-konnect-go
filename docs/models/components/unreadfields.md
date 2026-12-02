# UnreadFields


## Supported Types

### AICostBudgetScopeField

```go
unreadFields := components.CreateUnreadFieldsAICostBudgetScopeField(components.AICostBudgetScopeField{/* values here */})
```

### 

```go
unreadFields := components.CreateUnreadFieldsStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch unreadFields.Type {
	case components.UnreadFieldsTypeAICostBudgetScopeField:
		// unreadFields.AICostBudgetScopeField is populated
	case components.UnreadFieldsTypeStr:
		// unreadFields.Str is populated
}
```
