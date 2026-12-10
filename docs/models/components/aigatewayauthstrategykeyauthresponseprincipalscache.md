# AIGatewayAuthStrategyKeyAuthResponsePrincipalsCache

Shared Redis cache for Kong Identity principal lookups.

**Requires a minimum runtime version of `2.4`**.


## Fields

| Field                                                                                                                         | Type                                                                                                                          | Required                                                                                                                      | Description                                                                                                                   |
| ----------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| `Redis`                                                                                                                       | [*components.AIGatewayAuthStrategyKeyAuthResponseRedis](../../models/components/aigatewayauthstrategykeyauthresponseredis.md) | :heavy_minus_sign:                                                                                                            | The Redis connection for the shared principal cache. If you do not set it, each node uses only its own cache.                 |