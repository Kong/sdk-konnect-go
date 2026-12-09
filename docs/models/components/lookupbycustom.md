# LookupByCustom

Looks up a principal by a custom identity key/value pair. Reserved
`kong:` keys match case-insensitively; customer-defined keys match
exactly.



## Fields

| Field                      | Type                       | Required                   | Description                |
| -------------------------- | -------------------------- | -------------------------- | -------------------------- |
| `Type`                     | `string`                   | :heavy_check_mark:         | N/A                        |
| `Key`                      | `string`                   | :heavy_check_mark:         | The custom identity key.   |
| `Value`                    | `string`                   | :heavy_check_mark:         | The custom identity value. |