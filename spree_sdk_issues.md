# Problèmes `spree_sdk` à corriger

Liste des problèmes et limites rencontrés en intégrant `spree_sdk` **1.0.2** dans
l'app `store`. Chaque entrée indique ce qui a été vérifié et comment, pour
pouvoir reproduire avant de corriger.

- **Vérifié (test)** : observé sur une réponse réelle du store.
- **Vérifié (code)** : lu dans le code source du SDK, pas d'exécution.
- **Non testé** : hypothèse, à confirmer.

Le code de l'app qui contourne un problème y fait référence par son identifiant
(`SDK-xx`). Ce fichier est complété au fil de l'intégration.

## Résumé

| ID | Type | Titre | Statut |
|---|---|---|---|
| SDK-01 | Bug de documentation | `originalPrice` est décrit comme le prix comparatif, alors que c'est `price.compareAtAmount` | Vérifié (test) |
| SDK-02 | Limitation volontaire | Montants formatés (`display_*`) absents : l'app doit reformater elle-même | Vérifié (code + test) |
| SDK-03 | Limitation | Paramètres de paiement/livraison non typés (`extra` passé tel quel) | Vérifié (code) |
| SDK-04 | Limitation | `PaymentSession` quasi non typée (`raw`) | Vérifié (code) |
| SDK-05 | Absence de fonctionnalité | Aucun `User-Agent` configurable | Vérifié (code), risque non testé |
| SDK-06 | À clarifier | Pas de liste « produits d'une catégorie » ; l'endpoint renvoie 404 | Vérifié (test) |
| SDK-07 | Ergonomie | La variante par défaut est souvent non achetable, sans aide dans le SDK | Vérifié (test) |
| SDK-08 | À vérifier | Aucun filtre serveur connu pour « en promotion » | Non testé |

---

## SDK-01 — `originalPrice` est décrit comme le prix comparatif

- **Statut** : vérifié (test).
- **Où** : `lib/src/models/product.dart`, `Product.originalPrice` et
  `Variant.originalPrice`, tous deux commentés « Compare-at price, when set ».
- **Constat** : sur les 37 produits du store, `original_price` est `null` pour
  les 37. Le vrai prix comparatif est dans `price.compare_at_amount`
  (`"0.00"` quand il n'y a pas de promo ; 2 produits ont une promo).
- **Impact** : un consommateur qui suit la doc détecte zéro promotion.
- **Contournement dans l'app** : `isOnSale()` lit `price.compareAtAmount`
  (`lib/core/money.dart`).
- **Correction suggérée** : corriger le commentaire (`originalPrice` = prix
  avant application des price lists) et ajouter un helper du type
  `Price.compareAtAmountOrNull` (retourne `null` si absent ou `0`) et
  `Product.isOnSale` / `Product.discountPercent`.

## SDK-02 — Montants formatés absents

- **Statut** : vérifié (code + test).
- **Où** : `lib/src/models/meta.dart` (conventions) : « deprecated `display_*` /
  `*_in_cents` serializer fields are intentionally omitted (slate for removal in
  6.5) ».
- **Constat** : c'est un choix assumé, pas un oubli. Le serveur renvoie pourtant
  toujours `display_amount`, `display_compare_at_amount`, `display_total`,
  `display_amount_due`… et l'app n'y a pas accès.
- **Impact** : l'app doit reconstituer le formatage (symbole de devise,
  séparateurs) dans `lib/core/money.dart`, avec une table de symboles à
  maintenir. Le formatage serveur (locale, marché) est perdu.
- **Correction suggérée** : fournir un helper de formatage dans le SDK
  (`SpreeMoney.format(amount, currency, locale:)`) ou exposer les champs
  `display_*` en option, pour éviter que chaque app réécrive cette logique.

## SDK-03 — Paramètres de paiement et de livraison non typés

- **Statut** : vérifié (code).
- **Où** : `lib/src/models/params_checkout.dart` — `CreatePaymentSessionParams`,
  `CreatePaymentParams`, `UpdatePaymentSessionParams`,
  `CompletePaymentSessionParams`, `UpdateFulfillmentParams`. Chacune n'a qu'un
  `Map<String, Object?> extra` transmis tel quel (« No body field is pinned by
  the research pass »).
- **Impact** : l'app envoie `{'payment_method_id': ...}` sous forme de chaîne
  brute, d'après la doc TypeScript. Rien ne vérifie le nom du champ.
- **Correction suggérée** : typer au minimum `paymentMethodId` (création de
  session et de paiement) et `selectedDeliveryRateId` (fulfillment).

## SDK-04 — `PaymentSession` quasi non typée

- **Statut** : vérifié (code).
- **Où** : `lib/src/resources/payment_sessions.dart`, classe `PaymentSession` :
  seulement `id` et `status` sont typés, le reste est dans `raw`.
- **Impact** : impossible de lire proprement le montant, la devise ou
  `external_data` (données à transmettre au prestataire de paiement).
- **Correction suggérée** : typer `amount`, `currency` et `externalData`, en
  gardant `raw` pour le reste.

## SDK-05 — Aucun `User-Agent` configurable

- **Statut** : vérifié (code) pour l'absence ; le risque lui-même est non testé.
- **Où** : `SpreeConfig` / `HttpTransport` ne définissent aucun `User-Agent`
  (aucune occurrence dans le SDK). C'est donc celui par défaut de `dart:io` qui
  part.
- **Constat associé** : le store est derrière Cloudflare. Une requête avec le
  `User-Agent` par défaut de Python a été bloquée (erreur 1010, « signature de
  navigateur ») ; celles de `curl` passent. Le `User-Agent` de Dart n'a **pas**
  été testé.
- **Correction suggérée** : ajouter `userAgent` à `SpreeConfig` et l'envoyer
  dans `HttpTransport`.

## SDK-06 — Produits d'une catégorie

- **Statut** : vérifié (test).
- **Constat** : `CategoriesResource` n'a que `list` et `get`. La doc Spree
  mentionne `client.categories.products.list(...)` côté SDK TypeScript. Sur le
  store, `GET /api/v3/store/categories/{id}/products` et
  `.../categories/{permalink}/products` renvoient tous les deux
  `404 record_not_found « Category not found »`. Le filtre Ransack testé
  (`q[categories_id_eq]`) est ignoré (0 résultat).
- **À clarifier** : l'endpoint existe-t-il sur ce serveur ? Sous quel chemin ?
- **Contournement dans l'app** : liste des produits avec `expand=categories`,
  puis filtrage côté app.
- **Correction suggérée** : soit implémenter la ressource si l'endpoint existe,
  soit documenter le filtrage attendu.

## SDK-07 — Variante par défaut souvent non achetable

- **Statut** : vérifié (test).
- **Constat** sur le catalogue (37 produits, 87 variantes) :
  - 34 produits sur 37 ont une variante par défaut **sans prix**
    (`price.amount == null`, `purchasable == false`) ;
  - `buy_box_variant_id` est présent sur les 37 et désigne toujours une variante
    avec prix ; il ne coïncide avec la variante par défaut que 3 fois ;
  - 22 produits n'ont qu'une seule variante avec prix.
- **Détail serveur associé** : pour une variante sans prix, le serveur renvoie
  `amount: null` mais `display_amount: "$0.00"` et `amount_in_cents: 0`.
  `POST /carts/{id}/items` avec une telle variante répond
  `processing_error « … is not available in USD »`.
- **Impact** : ajouter `product.defaultVariantId` au panier échoue presque
  toujours sur ce catalogue.
- **Contournement dans l'app** : sélection d'une variante avec prix
  (`buyBoxVariantId` en priorité) dans le repository catalogue.
- **Correction suggérée** : exposer `Product.pricedVariants` /
  `Product.buyableVariant`, et documenter que `defaultVariant` peut ne pas être
  achetable.

## SDK-08 — Filtre « en promotion »

- **Statut** : non testé.
- **Constat** : je n'ai pas trouvé d'attribut Ransack documenté pour filtrer sur
  le prix comparatif. Aucun filtre n'a été essayé.
- **Contournement dans l'app** : filtrage côté app après récupération.
- **Action** : vérifier si un filtre serveur existe ; sinon rien à corriger dans
  le SDK.
