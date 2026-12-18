import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../core/ads/interstitial.dart';
import '../core/pdf_export.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';

/// The finished contract: readable, copyable, shareable and savable.
class PreviewPage extends StatelessWidget {
  const PreviewPage({
    super.key,
    required this.template,
    required this.body,
    required this.store,
  });

  final ContractTemplate template;
  final String body;
  final Store store;

  Future<void> _save(BuildContext context) async {
    await store.addContract(
      SavedContract(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        templateId: template.id,
        title: template.title(s.isAr),
        body: body,
        savedAt: DateTime.now(),
      ),
    );
    if (!context.mounted) return;
    toast(context, s['saved']);
    // A saved contract is a natural break; capped inside.
    Interstitial.maybeShow();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(s['preview']),
        actions: [
          IconButton(
            tooltip: s['save'],
            onPressed: () => _save(context),
            icon: const Icon(Icons.bookmark_add_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      DocCover(
                        motif: motifForTemplate(template.id),
                        groupId: template.groupId,
                        width: 52,
                        height: 66,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          template.title(s.isAr),
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE6DDCE)),
                    ),
                    child: SelectableText(
                      body,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.75,
                        color: const Color(0xFF23221F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        try {
                          await shareContractPdf(
                            title: template.title(s.isAr),
                            body: body,
                            isAr: s.isAr,
                            signFreelancer: s['signFreelancer'],
                            signClient: s['signClient'],
                          );
                        } catch (_) {
                          if (!context.mounted) return;
                          toast(context, s['pdfFailed']);
                        }
                      },
                      icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                      label: Text(s['sharePdf']),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        try {
                          final name = await saveContractPdf(
                            title: template.title(s.isAr),
                            body: body,
                            isAr: s.isAr,
                            signFreelancer: s['signFreelancer'],
                            signClient: s['signClient'],
                          );
                          if (!context.mounted) return;
                          toast(
                            context,
                            s['pdfSaved'].replaceAll('{name}', name),
                          );
                        } catch (_) {
                          if (!context.mounted) return;
                          toast(context, s['pdfFailed']);
                        }
                      },
                      icon: const Icon(Icons.save_alt_outlined, size: 18),
                      label: Text(s['savePdf']),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: body));
                        if (!context.mounted) return;
                        toast(context, s['copied']);
                      },
                      icon: const Icon(Icons.copy, size: 18),
                      label: Text(s['copy']),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => SharePlus.instance.share(
                        ShareParams(
                          text: body,
                          subject: template.title(s.isAr),
                        ),
                      ),
                      icon: const Icon(Icons.ios_share, size: 18),
                      label: Text(s['share']),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: const Color(0xFFF3ECE1),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              s.disclaimerText,
              style: theme.textTheme.labelSmall?.copyWith(
                color: const Color(0xFF6B6255),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
