// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../params_checkout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$UpdateCartParamsToJson(_UpdateCartParams instance) =>
    <String, dynamic>{'email': ?instance.email};

Map<String, dynamic> _$AddLineItemParamsToJson(_AddLineItemParams instance) =>
    <String, dynamic>{
      'variant_id': instance.variantId,
      'quantity': instance.quantity,
    };

Map<String, dynamic> _$UpdateLineItemParamsToJson(
  _UpdateLineItemParams instance,
) => <String, dynamic>{'quantity': ?instance.quantity};

Map<String, dynamic> _$CreatePaymentParamsToJson(
  _CreatePaymentParams instance,
) => <String, dynamic>{'payment_method_id': ?instance.paymentMethodId};

Map<String, dynamic> _$CreatePaymentSessionParamsToJson(
  _CreatePaymentSessionParams instance,
) => <String, dynamic>{'payment_method_id': ?instance.paymentMethodId};

Map<String, dynamic> _$UpdatePaymentSessionParamsToJson(
  _UpdatePaymentSessionParams instance,
) => <String, dynamic>{};

Map<String, dynamic> _$CompletePaymentSessionParamsToJson(
  _CompletePaymentSessionParams instance,
) => <String, dynamic>{'session_result': ?instance.sessionResult};

Map<String, dynamic> _$UpdateFulfillmentParamsToJson(
  _UpdateFulfillmentParams instance,
) => <String, dynamic>{
  'selected_delivery_rate_id': ?instance.selectedDeliveryRateId,
};
