import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:heloderma/l10n/app_localizations.dart';

import '../constants/icons.dart';
import '../services/file_storage_service.dart';
import '../theme/colors.dart' as HelodermaColors;
import '../theme/styles.dart' as Styles;

class AttachmentField extends StatelessWidget {
  final PickedAttachment? attachment;
  final bool busy;
  final VoidCallback onPickFile;
  final VoidCallback onRemove;

  const AttachmentField({
    super.key,
    required this.attachment,
    required this.busy,
    required this.onPickFile,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final file = attachment;
    if (file == null) return _emptyButton(context);
    return _fileCard(file);
  }

  Widget _emptyButton(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const double radius = 12;
    return DottedBorder(
      options: CustomPathDottedBorderOptions(
        customPath: (size) {
          return Path()
            ..moveTo(radius, 0)
            ..lineTo(size.width - radius, 0)
            ..arcToPoint(
              Offset(size.width, radius),
              radius: const Radius.circular(radius),
            )
            ..lineTo(size.width, size.height - radius)
            ..arcToPoint(
              Offset(size.width - radius, size.height),
              radius: const Radius.circular(radius),
            )
            ..lineTo(radius, size.height)
            ..arcToPoint(
              Offset(0, size.height - radius),
              radius: const Radius.circular(radius),
            )
            ..lineTo(0, radius)
            ..arcToPoint(
              const Offset(radius, 0),
              radius: const Radius.circular(radius),
            )
            ..close();
        },
        color: Colors.grey[300]!,
        strokeWidth: 1,
        dashPattern: const [4, 4],
      ),
      child: InkWell(
        onTap: busy ? null : onPickFile,
        borderRadius: const BorderRadius.all(Radius.circular(radius)),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (busy)
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                svgIcon('assets/ui/plus-gray.svg', size: 12),
              const SizedBox(width: 8),
              Text(
                l10n.choosePdfFile,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fileCard(PickedAttachment file) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: HelodermaColors.bgPink,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(12),
            child: svgIcon('assets/sharing/document.svg'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.H3,
                ),
                Text(
                  formatFileSize(file.size),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, size: 18, color: Colors.grey.shade600),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}
