import 'package:flutter/widgets.dart';
import 'package:hcraft/hcraft.dart';
import 'preview_scaffold.dart';

class PaginationPreview extends StatefulWidget {
  const PaginationPreview({super.key});

  @override
  State<PaginationPreview> createState() => _PaginationPreviewState();
}

class _PaginationPreviewState extends State<PaginationPreview> {
  int _standardPage = 1;
  int _simplePage = 1;

  @override
  Widget build(BuildContext context) {
    return PreviewScaffold(
      title: 'Pagination',
      children: [
        const PreviewSection('STANDARD PAGINATION'),
        HCraftPagination(
          currentPage: _standardPage,
          totalPages: 16,
          onPageChanged: (p) => setState(() => _standardPage = p),
        ),

        const PreviewSection('SIMPLE PAGINATION'),
        HCraftPagination.simple(
          currentPage: _simplePage,
          totalPages: 16,
          onPageChanged: (p) => setState(() => _simplePage = p),
        ),
      ],
    );
  }
}
