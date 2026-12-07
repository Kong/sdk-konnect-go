# AIGatewayModelFailoverCriteria

**`http_400` requires a minimum runtime version of `2.3`**.

**`http_401` requires a minimum runtime version of `2.3`**.

**`http_402` requires a minimum runtime version of `2.3`**.

**`http_405` requires a minimum runtime version of `2.3`**.

**`http_408` requires a minimum runtime version of `2.3`**.

**`http_409` requires a minimum runtime version of `2.3`**.

**`http_413` requires a minimum runtime version of `2.3`**.

**`http_415` requires a minimum runtime version of `2.3`**.

**`http_422` requires a minimum runtime version of `2.3`**.

**`http_522` requires a minimum runtime version of `2.3`**.

**`http_529` requires a minimum runtime version of `2.3`**.

**`http_5xx` requires a minimum runtime version of `2.3`**.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AIGatewayModelFailoverCriteriaError

// Open enum: custom values can be created with a direct type cast
custom := components.AIGatewayModelFailoverCriteria("custom_value")
```


## Values

| Name                                          | Value                                         |
| --------------------------------------------- | --------------------------------------------- |
| `AIGatewayModelFailoverCriteriaError`         | error                                         |
| `AIGatewayModelFailoverCriteriaHttp400`       | http_400                                      |
| `AIGatewayModelFailoverCriteriaHttp401`       | http_401                                      |
| `AIGatewayModelFailoverCriteriaHttp402`       | http_402                                      |
| `AIGatewayModelFailoverCriteriaHttp403`       | http_403                                      |
| `AIGatewayModelFailoverCriteriaHttp404`       | http_404                                      |
| `AIGatewayModelFailoverCriteriaHttp405`       | http_405                                      |
| `AIGatewayModelFailoverCriteriaHttp408`       | http_408                                      |
| `AIGatewayModelFailoverCriteriaHttp409`       | http_409                                      |
| `AIGatewayModelFailoverCriteriaHttp413`       | http_413                                      |
| `AIGatewayModelFailoverCriteriaHttp415`       | http_415                                      |
| `AIGatewayModelFailoverCriteriaHttp422`       | http_422                                      |
| `AIGatewayModelFailoverCriteriaHttp429`       | http_429                                      |
| `AIGatewayModelFailoverCriteriaHttp500`       | http_500                                      |
| `AIGatewayModelFailoverCriteriaHttp502`       | http_502                                      |
| `AIGatewayModelFailoverCriteriaHttp503`       | http_503                                      |
| `AIGatewayModelFailoverCriteriaHttp504`       | http_504                                      |
| `AIGatewayModelFailoverCriteriaHttp522`       | http_522                                      |
| `AIGatewayModelFailoverCriteriaHttp529`       | http_529                                      |
| `AIGatewayModelFailoverCriteriaHttp5xx`       | http_5xx                                      |
| `AIGatewayModelFailoverCriteriaInvalidHeader` | invalid_header                                |
| `AIGatewayModelFailoverCriteriaNonIdempotent` | non_idempotent                                |
| `AIGatewayModelFailoverCriteriaTimeout`       | timeout                                       |