// lib/models/pricing_output.dart
class PricingOutput {
  final double priceUsdAdjusted;
  final double priceWithHoldingCost;
  final double finalSellingPrice;
  final double profitAmount;
  final double vatAmount;
  final double csrAmount;

  const PricingOutput({
    required this.priceUsdAdjusted,
    required this.priceWithHoldingCost,
    required this.finalSellingPrice,
    required this.profitAmount,
    required this.vatAmount,
    required this.csrAmount,
  });

  factory PricingOutput.fromJson(Map<String, dynamic> json) {
    return PricingOutput(
      priceUsdAdjusted: (json['price_usd_adjusted'] as num).toDouble(),
      priceWithHoldingCost: (json['price_with_holding_cost'] as num).toDouble(),
      finalSellingPrice: (json['final_selling_price'] as num).toDouble(),
      profitAmount: (json['profit_amount'] as num).toDouble(),
      vatAmount: (json['vat_amount'] as num).toDouble(),
      csrAmount: (json['csr_amount'] as num).toDouble(),
    );
  }
}
