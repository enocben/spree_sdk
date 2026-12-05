## 2.0.1

### Added

- Expose the server-provided cart `id` while keeping it optional for existing
  constructors and older responses.

### Compatibility

- Freezed `.when()` callbacks for `Cart` must accept the new `id` value.

## 2.0.0

### Breaking changes

- Product, cart, and order models now include server-formatted `display_*`
  fields. Freezed `.when()` callbacks for models with new fields must accept
  the additional values, and `toJson()` includes the new keys (including null
  values).

### Added

- Add product sale helpers and buyable-variant selection.
- Add typed payment-session amount, currency, and provider data accessors.
- Add typed checkout fields for payment method, selected delivery rate, and
  payment-session result.
- Allow configuring the HTTP `User-Agent`.

## 1.0.2

- Make invalid base URL errors more actionable by showing the supplied URI and an absolute HTTP(S) example.

## 1.0.1

- Generate model value semantics, `copyWith`, and JSON serialization with Freezed.
- Preserve Store API request and response behavior for flattened fields, optional discount data, and product-filter variants.
- Improve the package description for pub.dev.

## 1.0.0

- Initial version.
