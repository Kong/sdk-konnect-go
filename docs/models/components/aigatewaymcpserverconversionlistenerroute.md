# AIGatewayMCPServerConversionListenerRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerConversionListenerRoute := components.CreateAIGatewayMCPServerConversionListenerRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerConversionListenerRoute.Type {
	case components.AIGatewayMCPServerConversionListenerRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerConversionListenerRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
