import 'package:spree_sdk/src/models/meta.dart';
import 'package:spree_sdk/src/models/product.dart';
import 'package:test/test.dart';

import 'fixture_helpers.dart';

void main() {
  group('Product minimal', () {
    test('parses required-only shape with nulls and empty tags', () {
      final product = Product.fromJson(loadFixture('product_minimal.json'));

      expect(product.id, 'prod_001');
      expect(product.slug, 'canvas-backpack');
      expect(product.variantCount, 1);
      expect(product.tags, isEmpty);
      expect(product.metaTitle, isNull);
      expect(product.price!.amount, isA<String>());
      expect(product.price!.amount, '89.99');
      expect(product.price!.currency, CurrencyCode.usd);
      expect(product.originalPrice, isNull);
      expect(product.seller, isNull);
      expect(product.variants, isNull);
      expect(product.media, isNull);
    });

    test('absent optional associations stay null', () {
      // Live evidence 2026-12-05: under sparse fieldsets the server omits
      // every non-requested attribute, so all Product fields except id and
      // name are nullable and absent fields parse to null.
      final json = Map<String, Object?>.of(loadFixture('product_minimal.json'))
        ..remove('tags');
      final product = Product.fromJson(json);
      expect(product.tags, isNull);
    });

    test('parses the verified sparse live shape {id, name} only', () {
      // Captured live 2026-12-05: GET /products?fields=name returned items
      // containing exactly {id, name}.
      final product = Product.fromJson(const {
        'id': 'prod_EfhxLZ9ck8',
        'name': 'Automatic Espresso Machine',
      });
      expect(product.id, 'prod_EfhxLZ9ck8');
      expect(product.name, 'Automatic Espresso Machine');
      expect(product.slug, isNull);
      expect(product.price, isNull);
      expect(product.variantCount, isNull);
    });
  });

  group('Product expanded', () {
    test('parses variants, media, options, categories and seller', () {
      final product = Product.fromJson(loadFixture('product_expanded.json'));

      expect(product.tags, ['outdoor', 'canvas']);
      expect(product.variants, hasLength(1));
      final variant = product.variants!.first;
      expect(variant.sku, 'CB-CHAR');
      expect(variant.weight, 0.8);
      expect(variant.weightUnit, WeightUnit.kg);
      expect(variant.dimensionsUnit, DimensionUnit.cm);
      expect(variant.purchaseUnit, PurchaseUnit.unit);
      expect(variant.optionValues.first.optionTypeName, 'color');

      expect(product.primaryMedia, isNull);
      expect(product.media, hasLength(1));
      expect(product.media!.first.mediaType, MediaType.image);
      expect(product.optionTypes!.first.kind, OptionTypeKind.colorSwatch);
      expect(product.categories!.first.permalink, 'bags/backpacks');
      expect(product.seller!.slug, 'trailhead-supply');
      expect(product.priorPrice!.amount, '99.99');
      expect(product.customFields!.first.key, 'season');
    });

    test('round-trips through toJson', () {
      final product = Product.fromJson(loadFixture('product_expanded.json'));
      expect(Product.fromJson(product.toJson()), equals(product));
    });

    test('copyWith updates a value without changing the original', () {
      final product = Product.fromJson(loadFixture('product_expanded.json'));
      final renamed = product.copyWith(name: 'New product name');

      expect(product.name, isNot('New product name'));
      expect(renamed.name, 'New product name');
      expect(renamed.price, same(product.price));
    });
  });

  group('Variant / Price edge cases', () {
    test('detects compare-at promotions and selects a buyable variant', () {
      final product = Product.fromJson(
        Map<String, Object?>.from(loadFixture('product_expanded.json'))
          ..addAll(<String, Object?>{
            'buy_box_variant_id': 'variant_002',
            'variants': <Object?>[
              <String, Object?>{
                'id': 'variant_001',
                'product_id': 'prod_test',
                'options_text': 'Small',
                'track_inventory': false,
                'media_count': 0,
                'purchasable': false,
                'in_stock': false,
                'backorderable': false,
                'preorder': false,
                'weight_unit': 'kg',
                'dimensions_unit': 'cm',
                'minimum_order_quantity': 1,
                'order_multiple': 1,
                'purchase_unit': 'unit',
                'price': <String, Object?>{'id': 'price_001', 'amount': null},
                'option_values': <Object?>[],
              },
              <String, Object?>{
                'id': 'variant_002',
                'product_id': 'prod_test',
                'options_text': 'Large',
                'track_inventory': false,
                'media_count': 0,
                'purchasable': true,
                'in_stock': true,
                'backorderable': false,
                'preorder': false,
                'weight_unit': 'kg',
                'dimensions_unit': 'cm',
                'minimum_order_quantity': 1,
                'order_multiple': 1,
                'purchase_unit': 'unit',
                'price': <String, Object?>{
                  'id': 'price_002',
                  'amount': '20.00',
                  'compare_at_amount': '25.00',
                  'display_amount': '\$20.00',
                  'display_compare_at_amount': '\$25.00',
                },
                'option_values': <Object?>[],
              },
            ],
          }),
      );

      expect(product.pricedVariants, hasLength(1));
      expect(product.buyableVariant?.id, 'variant_002');
      expect(product.price!.compareAtAmountOrNull, '119.99');
      expect(product.discountPercent, 25);
      expect(product.variants!.last.price.compareAtAmountOrNull, '25.00');
      expect(product.variants!.last.price.displayAmount, '\$20.00');
    });

    test('unknown units and purchase unit fall back safely', () {
      final json =
          Map<String, Object?>.of(
              (loadFixture('product_expanded.json')['variants'] as List).first
                  as Map<String, Object?>,
            )
            ..['weight_unit'] = 'stone'
            ..['purchase_unit'] = 'pallet'
            ..['price'] = const <String, Object?>{
              'id': 'price_001',
              'currency': 'ZZZ',
            };
      final variant = Variant.fromJson(json);

      expect(variant.weightUnit, WeightUnit.unknown);
      expect(variant.purchaseUnit, PurchaseUnit.unknown);
      expect(variant.price.currency, CurrencyCode.unknown);
      expect(variant.price.amount, isNull);
    });

    test('money stays a decimal string, never a number', () {
      final product = Product.fromJson(loadFixture('product_expanded.json'));
      expect(product.price!.amount, isA<String>());
      expect(product.originalPrice!.amount, isA<String>());
    });
  });

  group('Product live robustness (verified against a real server)', () {
    test('accepts a null price id inside expanded variants', () {
      // Live evidence 2026-12-05: GET /products/{id}?expand=variants sent
      // variant price objects with id = null, although Price.ts and
      // store.yaml declare id required (sources conflict).
      final product = Product.fromJson(
        loadFixture('product_minimal.json'),
      );
      final price = product.price!.copyWith(id: null);
      expect(price.id, isNull);
      expect(price.amount, isA<String?>());
    });

    test('accepts a missing slug under sparse fieldsets', () {
      // Live evidence 2026-12-05: GET /products?fields=name omitted slug.
      final json = Map<String, Object?>.of(loadFixture('product_minimal.json'))
        ..remove('slug');
      final product = Product.fromJson(json);
      expect(product.slug, isNull);
      expect(product.name, isNotEmpty);
    });
  });

  group('ProductFiltersResponse', () {
    test('parses all four facet kinds plus sort options', () {
      final response = ProductFiltersResponse.fromJson(
        loadFixture('product_filters.json'),
      );

      expect(response.totalCount, 42);
      expect(response.filters, hasLength(5));

      final priceRange = response.filters[0] as ProductFilterPriceRange;
      expect(priceRange.min, '10.00');
      expect(priceRange.currency, CurrencyCode.usd);

      final availability = response.filters[1] as ProductFilterAvailability;
      expect(availability.options.map((e) => e.id), [
        StockAvailability.inStock,
        StockAvailability.outOfStock,
      ]);

      final option = response.filters[2] as ProductFilterOption;
      expect(option.kind, OptionTypeKind.colorSwatch);
      expect(option.options.first.count, 12);

      final category = response.filters[3] as ProductFilterCategory;
      expect(category.options.first.permalink, 'bags/backpacks');

      expect(response.sortOptions.first.label, 'Name A-Z');
      expect(response.sortOptions[1].label, isNull);
    });

    test('unrecognized facet types are kept, not thrown', () {
      final response = ProductFiltersResponse.fromJson(
        loadFixture('product_filters.json'),
      );
      final unknown = response.filters[4] as ProductFilterUnknown;

      expect(unknown.id, 'future-facet');
      expect(unknown.raw['type'], 'upcoming_facet_kind');
      expect(unknown.toJson()['whatever'], 'kept-raw');
    });

    test('unknown availability ids fall back safely', () {
      final option = ProductFilterAvailabilityOption.fromJson(
        const <String, Object?>{'id': 'backordered', 'count': 1},
      );
      expect(option.id, StockAvailability.unknown);
    });

    test('round-trips through toJson', () {
      final response = ProductFiltersResponse.fromJson(
        loadFixture('product_filters.json'),
      );
      final reparsed = ProductFiltersResponse.fromJson(response.toJson());
      expect(reparsed, equals(response));
    });

    test('tolerates the verified live response with id = null', () {
      // Captured live 2026-12-05: GET /products/filters sent
      // {"id": null, "default_sort": "manual", "total_count": 37, ...}
      // although ProductFilters.ts and store.yaml declare id required.
      final json = Map<String, Object?>.of(loadFixture('product_filters.json'))
        ..['id'] = null;
      final response = ProductFiltersResponse.fromJson(json);
      expect(response.id, isNull);
      expect(response.defaultSort, isNotNull);
      expect(response.totalCount, isNotNull);
      expect(response.filters, isNotEmpty);
    });
  });
}
