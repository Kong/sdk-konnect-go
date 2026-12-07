# SchemaValidationInlineSchemaConfigProtobuf

The configuration of an inline schema when using Protobuf.

**Requires a minimum runtime version of `1.4`**.


## Fields

| Field                                             | Type                                              | Required                                          | Description                                       |
| ------------------------------------------------- | ------------------------------------------------- | ------------------------------------------------- | ------------------------------------------------- |
| `Schema`                                          | `string`                                          | :heavy_check_mark:                                | A schema that applies according to `schema_type`. |
| `SchemaType`                                      | `string`                                          | :heavy_check_mark:                                | N/A                                               |
| `MessageName`                                     | `string`                                          | :heavy_check_mark:                                | Fully-qualified protobuf message name.            |