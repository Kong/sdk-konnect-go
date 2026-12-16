# AIGatewaySessionAffinityStorageRedisCloudAuthentication

Auth related config for connecting to a Cloud Provider's Redis instance.


## Supported Types

### AIGatewayRedisAWSAuthentication

```go
aiGatewaySessionAffinityStorageRedisCloudAuthentication := components.CreateAIGatewaySessionAffinityStorageRedisCloudAuthenticationAws(components.AIGatewayRedisAWSAuthentication{/* values here */})
```

### AIGatewayRedisAzureAuthentication

```go
aiGatewaySessionAffinityStorageRedisCloudAuthentication := components.CreateAIGatewaySessionAffinityStorageRedisCloudAuthenticationAzure(components.AIGatewayRedisAzureAuthentication{/* values here */})
```

### AIGatewayRedisGCPAuthentication

```go
aiGatewaySessionAffinityStorageRedisCloudAuthentication := components.CreateAIGatewaySessionAffinityStorageRedisCloudAuthenticationGcp(components.AIGatewayRedisGCPAuthentication{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewaySessionAffinityStorageRedisCloudAuthentication.Type {
	case components.AIGatewaySessionAffinityStorageRedisCloudAuthenticationTypeAws:
		// aiGatewaySessionAffinityStorageRedisCloudAuthentication.AIGatewayRedisAWSAuthentication is populated
	case components.AIGatewaySessionAffinityStorageRedisCloudAuthenticationTypeAzure:
		// aiGatewaySessionAffinityStorageRedisCloudAuthentication.AIGatewayRedisAzureAuthentication is populated
	case components.AIGatewaySessionAffinityStorageRedisCloudAuthenticationTypeGcp:
		// aiGatewaySessionAffinityStorageRedisCloudAuthentication.AIGatewayRedisGCPAuthentication is populated
}
```
