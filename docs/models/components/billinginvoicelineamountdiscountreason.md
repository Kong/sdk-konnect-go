# BillingInvoiceLineAmountDiscountReason

The reason this discount was applied.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.BillingInvoiceLineAmountDiscountReasonMaximumSpend

// Open enum: custom values can be created with a direct type cast
custom := components.BillingInvoiceLineAmountDiscountReason("custom_value")
```


## Values

| Name                                                       | Value                                                      |
| ---------------------------------------------------------- | ---------------------------------------------------------- |
| `BillingInvoiceLineAmountDiscountReasonMaximumSpend`       | maximum_spend                                              |
| `BillingInvoiceLineAmountDiscountReasonRatecardPercentage` | ratecard_percentage                                        |
| `BillingInvoiceLineAmountDiscountReasonRatecardUsage`      | ratecard_usage                                             |