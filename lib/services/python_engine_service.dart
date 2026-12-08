// lib/services/python_engine_service.dart
import 'dart:convert';
import 'dart:io';
import '../models/pricing_output.dart';

class PythonEngineService {
  Future<PricingOutput> runEngine({
    required double pBase,
    required double usdBuy,
    required double usdToday,
    required double t,
    required double m,
    required double profit,
    required double fee,
    double supplierDiscount = 0.0,
    double customerDiscount = 0.0,
    double vat = 0.0,
    double csr = 0.0,
  }) async {
    final result = await Process.run('python3', [
      'engine/engine.py',
      '--json',
      '--p-base',
      '$pBase',
      '--usd-buy',
      '$usdBuy',
      '--usd-today',
      '$usdToday',
      '--t',
      '$t',
      '--m',
      '$m',
      '--profit',
      '$profit',
      '--fee',
      '$fee',
      '--supplier-discount',
      '$supplierDiscount',
      '--customer-discount',
      '$customerDiscount',
      '--vat',
      '$vat',
      '--csr',
      '$csr',
    ]);

    if (result.exitCode != 0) {
      throw Exception('خطا در اجرای engine.py: ${result.stderr}');
    }

    final decoded =
        jsonDecode(result.stdout.toString().trim()) as Map<String, dynamic>;
    return PricingOutput.fromJson(decoded);
  }
}
