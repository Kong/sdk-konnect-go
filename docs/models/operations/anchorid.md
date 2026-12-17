# AnchorID

Filter using **one** of the following operators: `eq`, `neq`


## Fields

| Field                                         | Type                                          | Required                                      | Description                                   | Example                                       |
| --------------------------------------------- | --------------------------------------------- | --------------------------------------------- | --------------------------------------------- | --------------------------------------------- |
| `Eq`                                          | `*string`                                     | :heavy_minus_sign:                            | The field exactly matches the provided value. | ?filter[field_name_here][eq]=foo              |
| `Neq`                                         | `*string`                                     | :heavy_minus_sign:                            | The field does not match the provided value.  | ?filter[field_name_here][neq]=bar             |