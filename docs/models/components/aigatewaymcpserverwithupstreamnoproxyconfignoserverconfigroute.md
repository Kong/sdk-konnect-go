# AIGatewayMCPServerWithUpstreamNoProxyConfigNoServerConfigRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerWithUpstreamNoProxyConfigNoServerConfigRoute := components.CreateAIGatewayMCPServerWithUpstreamNoProxyConfigNoServerConfigRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerWithUpstreamNoProxyConfigNoServerConfigRoute.Type {
	case components.AIGatewayMCPServerWithUpstreamNoProxyConfigNoServerConfigRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerWithUpstreamNoProxyConfigNoServerConfigRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
