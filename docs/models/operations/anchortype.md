# AnchorType

Filter using **one** of the following operators: `eq`, `oeq`


## Fields

| Field                                         | Type                                          | Required                                      | Description                                   | Example                                       |
| --------------------------------------------- | --------------------------------------------- | --------------------------------------------- | --------------------------------------------- | --------------------------------------------- |
| `Eq`                                          | `*string`                                     | :heavy_minus_sign:                            | The field exactly matches the provided value. | ?filter[field_name_here][eq]=foo              |
| `Oeq`                                         | `*string`                                     | :heavy_minus_sign:                            | The field matches any of the provided values. | ?filter[field_name_here][oeq]=foo,bar         |