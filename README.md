# Acme Widget Basket

A Ruby command-line basket pricing engine for the Acme Widget Co technical assessment. The application calculates order totals from product codes, applying promotional offers and tiered delivery charges.

## Problem overview

Acme Widget Co sells three products:

| Code | Product      | Price  |
|------|--------------|--------|
| R01  | Red Widget   | $32.95 |
| G01  | Green Widget | $24.95 |
| B01  | Blue Widget  | $7.95  |

Delivery is charged based on the basket subtotal **after** offers are applied:

| Subtotal        | Delivery |
|-----------------|----------|
| Under $50       | $4.95    |
| $50 to $89.99   | $2.95    |
| $90 or more     | Free     |

One offer is available: buy one red widget, get the second red widget half price (rounded down to the nearest cent).

## Installation

Requires Ruby 3.x and Bundler.

```bash
git clone <repository-url>
cd acme-widget-basket
bundle install
```

## Running tests

```bash
bundle exec rspec
```

Or via Rake:

```bash
bundle exec rake
```

## CLI usage

Pass product codes as arguments:

```bash
ruby bin/acme_basket R01 R01 G01
# => $95.27
```

Invalid product codes print an error to stderr and exit with status 1:

```bash
ruby bin/acme_basket R01 X99
# Unknown product code: X99
```

## Example totals

| Items                     | Total   |
|---------------------------|---------|
| B01, G01                  | $37.85  |
| R01, R01                  | $54.37  |
| R01, G01                  | $60.85  |
| B01, B01, R01, R01, R01  | $98.27  |

## Design

The codebase separates pricing concerns into small, composable objects:

```
Basket
  ├── Catalogue        (product lookup)
  ├── DeliveryRules    (tiered delivery charges)
  └── Offers[]         (discount strategies)
        └── BuyOneGetSecondHalfPrice
```

- **Basket** orchestrates pricing: sums item prices, applies offers, then adds delivery.
- **Catalogue** maps product codes to `Product` records and raises `UnknownProductError` for invalid codes.
- **DeliveryRules** holds an ordered list of `DeliveryRule` thresholds and returns the first matching charge.
- **Offers** are independent strategy objects. Each `#apply(items)` returns a discount (negative `Money`) for the items it affects.
- **Money** wraps integer cents internally to avoid floating-point rounding errors.

A `Factory` module wires the default catalogue, delivery rules, and offers for the CLI and tests.

## Assumptions

- All monetary values are stored and calculated in integer cents.
- Half-price discounts use integer division (`3295 / 2 => 1647` cents).
- Delivery is calculated on the post-offer subtotal, not the pre-discount total.
- An empty basket returns `$0.00` with no delivery charge.
- Multiple offers can be registered; each applies independently and discounts are summed.
- Product codes are case-sensitive.

## Trade-offs

- **No gem packaging**: The project is a plain Ruby library with a CLI script rather than a published gem, keeping setup simple for reviewers.
- **Offer interface returns a discount delta** rather than a discounted subtotal, so the basket can sum multiple offers without re-calculating line items.
- **Factory for defaults**: Production wiring lives in one place; tests can inject custom catalogues and rules for boundary cases.
- **Formatted string from `#total`**: The assessment specifies a dollar string return value. A future API might expose raw `Money` and format at the presentation layer.

## Author

[itech-sniper](https://github.com/itech-sniper)
