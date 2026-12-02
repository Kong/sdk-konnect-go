# CreateGroupKeyBody

Key to be created


## Supported Types

### CreateGroupKeyBodyImported

```go
createGroupKeyBody := components.CreateCreateGroupKeyBodyImported(components.CreateGroupKeyBodyImported{/* values here */})
```

### CreateGroupKeyBodyv1

```go
createGroupKeyBody := components.CreateCreateGroupKeyBodyV1(components.CreateGroupKeyBodyv1{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch createGroupKeyBody.Type {
	case components.CreateGroupKeyBodyTypeImported:
		// createGroupKeyBody.CreateGroupKeyBodyImported is populated
	case components.CreateGroupKeyBodyTypeV1:
		// createGroupKeyBody.CreateGroupKeyBodyv1 is populated
}
```
