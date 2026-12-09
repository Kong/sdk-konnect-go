# LookupBy

The identity used to look up a principal. The `type` field
determines the identity kind and the required fields.



## Supported Types

### LookupByCustom

```go
lookupBy := components.CreateLookupByCustom(components.LookupByCustom{/* values here */})
```

### LookupByOIDC

```go
lookupBy := components.CreateLookupByOidc(components.LookupByOIDC{/* values here */})
```

### LookupByAuthServerClient

```go
lookupBy := components.CreateLookupByAuthServerClient(components.LookupByAuthServerClient{/* values here */})
```

### LookupByCPConsumer

```go
lookupBy := components.CreateLookupByControlPlaneConsumer(components.LookupByCPConsumer{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch lookupBy.Type {
	case components.LookupByTypeCustom:
		// lookupBy.LookupByCustom is populated
	case components.LookupByTypeOidc:
		// lookupBy.LookupByOIDC is populated
	case components.LookupByTypeAuthServerClient:
		// lookupBy.LookupByAuthServerClient is populated
	case components.LookupByTypeControlPlaneConsumer:
		// lookupBy.LookupByCPConsumer is populated
}
```
