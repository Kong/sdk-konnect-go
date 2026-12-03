# AIGatewayMCPServerConversionListenerResponseRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerConversionListenerResponseRoute := components.CreateAIGatewayMCPServerConversionListenerResponseRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerConversionListenerResponseRoute.Type {
	case components.AIGatewayMCPServerConversionListenerResponseRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerConversionListenerResponseRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
