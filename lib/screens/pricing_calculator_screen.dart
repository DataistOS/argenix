// lib/screens/pricing_calculator_screen.dart
import 'package:flutter/material.dart';
import '../models/pricing_output.dart';
import '../services/python_engine_service.dart';

class PricingCalculatorScreen extends StatefulWidget {
  const PricingCalculatorScreen({super.key});

  @override
  State<PricingCalculatorScreen> createState() =>
      _PricingCalculatorScreenState();
}

class _PricingCalculatorScreenState extends State<PricingCalculatorScreen> {
  final _service = PythonEngineService();

  final _pBaseCtrl = TextEditingController(text: '100000');
  final _usdBuyCtrl = TextEditingController(text: '100000');
  final _usdTodayCtrl = TextEditingController(text: '200000');
  final _tCtrl = TextEditingController(text: '6');
  final _mCtrl = TextEditingController(text: '0.015');
  final _profitCtrl = TextEditingController(text: '0.25');
  final _feeCtrl = TextEditingController(text: '0.05');
  final _supDiscCtrl = TextEditingController(text: '0.0');
  final _custDiscCtrl = TextEditingController(text: '0.0');
  final _vatCtrl = TextEditingController(text: '0.10');
  final _csrCtrl = TextEditingController(text: '0.01');

  PricingOutput? _output;
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [
      _pBaseCtrl,
      _usdBuyCtrl,
      _usdTodayCtrl,
      _tCtrl,
      _mCtrl,
      _profitCtrl,
      _feeCtrl,
      _supDiscCtrl,
      _custDiscCtrl,
      _vatCtrl,
      _csrCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String _formatToman(double value) {
    final isNegative = value < 0;
    final absVal = value.abs();
    final parts = absVal.toStringAsFixed(2).split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    final decPart = parts[1] == '00' ? '' : '.${parts[1]}';
    return '${isNegative ? '-' : ''}$intPart$decPart تومان';
  }

  Future<void> _calculate() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final res = await _service.runEngine(
        pBase: double.parse(_pBaseCtrl.text.trim()),
        usdBuy: double.parse(_usdBuyCtrl.text.trim()),
        usdToday: double.parse(_usdTodayCtrl.text.trim()),
        t: double.parse(_tCtrl.text.trim()),
        m: double.parse(_mCtrl.text.trim()),
        profit: double.parse(_profitCtrl.text.trim()),
        fee: double.parse(_feeCtrl.text.trim()),
        supplierDiscount: double.parse(_supDiscCtrl.text.trim()),
        customerDiscount: double.parse(_custDiscCtrl.text.trim()),
        vat: double.parse(_vatCtrl.text.trim()),
        csr: double.parse(_csrCtrl.text.trim()),
      );
      setState(() => _output = res);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    IconData? icon,
  }) {
    return SizedBox(
      width: 250,
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon, size: 18) : null,
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: scheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(spacing: 14, runSpacing: 14, children: children),
          ],
        ),
      ),
    );
  }

  Widget _resultRow(String title, double amount, {bool highlight = false}) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 14,
        vertical: highlight ? 12 : 8,
      ),
      decoration: highlight
          ? BoxDecoration(
              color: scheme.primaryContainer.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(10),
            )
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: highlight ? FontWeight.bold : FontWeight.w500,
              fontSize: highlight ? 15 : 14,
            ),
          ),
          Text(
            _formatToman(amount),
            style: TextStyle(
              fontWeight: highlight ? FontWeight.bold : FontWeight.w600,
              fontSize: highlight ? 16 : 14,
              color: highlight ? scheme.primary : null,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: scheme.surfaceContainerLowest,
        appBar: AppBar(
          title: const Text('Argenix — کنترل‌سنتر قیمت‌گذاری'),
          centerTitle: false,
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _sectionCard(
                    title: 'قیمت خرید و نرخ ارز',
                    icon: Icons.currency_exchange,
                    children: [
                      _field(
                        'قیمت خرید اولیه (تومان)',
                        _pBaseCtrl,
                        icon: Icons.sell_outlined,
                      ),
                      _field('دلار روز خرید', _usdBuyCtrl, icon: Icons.history),
                      _field(
                        'دلار امروز',
                        _usdTodayCtrl,
                        icon: Icons.trending_up,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _sectionCard(
                    title: 'مدت نگهداری، سود و کارمزد',
                    icon: Icons.analytics_outlined,
                    children: [
                      _field(
                        'مدت ماندگاری (ماه)',
                        _tCtrl,
                        icon: Icons.schedule,
                      ),
                      _field(
                        'هزینه خواب ماهانه (مثال: 0.015)',
                        _mCtrl,
                        icon: Icons.warehouse_outlined,
                      ),
                      _field(
                        'حاشیه سود (مثال: 0.25)',
                        _profitCtrl,
                        icon: Icons.savings_outlined,
                      ),
                      _field(
                        'کمیسیون و هزینه فروش (مثال: 0.05)',
                        _feeCtrl,
                        icon: Icons.receipt_long_outlined,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _sectionCard(
                    title: 'تخفیف‌ها، مالیات و مسئولیت اجتماعی',
                    icon: Icons.tune,
                    children: [
                      _field(
                        'تخفیف تأمین‌کننده',
                        _supDiscCtrl,
                        icon: Icons.local_offer_outlined,
                      ),
                      _field(
                        'تخفیف مشتری',
                        _custDiscCtrl,
                        icon: Icons.discount_outlined,
                      ),
                      _field(
                        'ارزش افزوده (VAT)',
                        _vatCtrl,
                        icon: Icons.account_balance_outlined,
                      ),
                      _field(
                        'مسئولیت اجتماعی (CSR)',
                        _csrCtrl,
                        icon: Icons.volunteer_activism_outlined,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      FilledButton.icon(
                        onPressed: _loading ? null : _calculate,
                        icon: _loading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.calculate),
                        label: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 4,
                          ),
                          child: Text(
                            _loading
                                ? 'در حال محاسبه و تولید SDK...'
                                : 'محاسبه و همگام‌سازی SDK',
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 16),
                    Card(
                      color: scheme.errorContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(
                          _error!,
                          style: TextStyle(color: scheme.onErrorContainer),
                        ),
                      ),
                    ),
                  ],
                  if (_output != null) ...[
                    const SizedBox(height: 20),
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: scheme.primary.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'نتیجه محاسبه و وضعیت SDK',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _resultRow(
                              'به‌روزرسانی دلاری',
                              _output!.priceUsdAdjusted,
                            ),
                            const Divider(height: 12),
                            _resultRow(
                              'بهای تمام‌شده با خواب سرمایه',
                              _output!.priceWithHoldingCost,
                            ),
                            const Divider(height: 12),
                            _resultRow(
                              'قیمت فروش نهایی (پیشنهادی)',
                              _output!.finalSellingPrice,
                              highlight: true,
                            ),
                            const Divider(height: 12),
                            _resultRow('مبلغ سود خالص', _output!.profitAmount),
                            const Divider(height: 12),
                            _resultRow('سهم ارزش افزوده', _output!.vatAmount),
                            const Divider(height: 12),
                            _resultRow(
                              'سهم مسئولیت اجتماعی (CSR)',
                              _output!.csrAmount,
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'فایل‌های sdk/go/pricing_engine.go و sdk/flutter/pricing_engine.dart به‌روزرسانی شدند.',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
