import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../contract_engine.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../widgets.dart';
import 'ladder_page.dart';

enum ToolKind { lateFee, deposit, killFee, dayRate }

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tools = [
      (ToolKind.lateFee, s['toolLateFee'], Icons.timer_outlined),
      (ToolKind.deposit, s['toolDeposit'], Icons.pie_chart_outline),
      (ToolKind.killFee, s['toolKillFee'], Icons.cancel_outlined),
      (ToolKind.dayRate, s['toolRateCheck'], Icons.today_outlined),
      (ToolKind.dayRate, s['toolLadder'], Icons.stairs_outlined),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(s['homeTools'])),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 26),
        itemCount: tools.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final (kind, title, icon) = tools[i];
          return Card(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppConfig.seed.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppConfig.seed, size: 20),
              ),
              title: Text(title, style: theme.textTheme.titleMedium),
              trailing: const Icon(Icons.chevron_right, size: 20),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => i == 4
                      ? const LadderPage()
                      : CalculatorPage(kind: kind, title: title),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.kind, required this.title});

  final ToolKind kind;
  final String title;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _a = TextEditingController(text: '');
  final _b = TextEditingController(text: '');
  final _c = TextEditingController(text: '');

  @override
  void initState() {
    super.initState();
    switch (widget.kind) {
      case ToolKind.lateFee:
        _a.text = '2000';
        _b.text = '30';
        _c.text = '1.5';
      case ToolKind.deposit:
        _a.text = '2400';
        _c.text = '50';
      case ToolKind.killFee:
        _a.text = '3000';
        _b.text = '40';
        _c.text = '25';
      case ToolKind.dayRate:
        _a.text = '2400';
        _b.text = '12';
    }
  }

  @override
  void dispose() {
    _a.dispose();
    _b.dispose();
    _c.dispose();
    super.dispose();
  }

  double _v(TextEditingController c) =>
      double.tryParse(c.text.replaceAll(',', '.').trim()) ?? 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = _v(_a);
    final b = _v(_b);
    final c = _v(_c);
    final List<Widget> fields;
    final List<(String, String)> results;
    switch (widget.kind) {
      case ToolKind.lateFee:
        final fee =
            lateFee(invoice: a, daysLate: b.round(), monthlyRatePercent: c);
        fields = [
          _field(s['calcInvoice'], _a),
          _field(s['calcDaysLate'], _b),
          _field(s['calcRate'], _c),
        ];
        results = [
          (s['calcLateFeeResult'], money(fee)),
          (s['calcTotal'], money(a + fee)),
        ];
      case ToolKind.deposit:
        final split = depositSplit(fee: a, percent: c);
        fields = [
          _field(s['calcProjectFee'], _a),
          _field(s['calcDepositPct'], _c),
        ];
        results = [
          (s['calcDepositNow'], money(split.now)),
          (s['calcBalance'], money(split.balance)),
        ];
      case ToolKind.killFee:
        final payout = cancellationPayout(
          fee: a,
          workDonePercent: b,
          killFeePercent: c,
        );
        fields = [
          _field(s['calcProjectFee'], _a),
          _field(s['calcWorkDays'], _b),
          _field(s['calcKillFeePct'], _c),
        ];
        results = [(s['calcKillFeeResult'], money(payout))];
      case ToolKind.dayRate:
        final rate = dayRate(fee: a, days: b);
        fields = [
          _field(s['calcProjectFee'], _a),
          _field(s['calcWorkDays'], _b),
        ];
        results = [(s['calcDayRate'], money(rate))];
    }
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          ...fields,
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppConfig.seed,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                for (final (label, value) in results)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            label,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        Text(
                          value,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          NoteBox(
            s.isAr
                ? 'الأرقام إرشادية وتُحسب ببساطة. راجع عقدك والقانون المحلي قبل الاعتماد عليها في مطالبة.'
                : 'These figures are a simple guide. Check your contract and local law before relying on them in a claim.',
            icon: Icons.info_outline,
          ),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppConfig.seed,
                ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }
}
