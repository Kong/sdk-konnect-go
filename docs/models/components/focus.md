# Focus

The FOCUS options of each export, with defaults applied.

`null` unless `dataset` is `focus`.


## Supported Types

### AICostFocusOptions

```go
focus := components.CreateFocusAICostFocusOptions(components.AICostFocusOptions{/* values here */})
```

### 

```go
focus := components.CreateFocusStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch focus.Type {
	case components.FocusTypeAICostFocusOptions:
		// focus.AICostFocusOptions is populated
	case components.FocusTypeStr:
		// focus.Str is populated
}
```
