import 'package:flutter/material.dart';

class PaginatedListView extends StatefulWidget {
  final ScrollController scrollController;
  final Function(int? offset) onPaginate;
  final int? totalCount;
  final int? offset;
  final int? perPage;
  final Widget itemView;
  final bool enabledPagination;
  final bool reverse;
  final bool isHorizontal;

  const PaginatedListView({
    super.key,
    required this.scrollController,
    required this.onPaginate,
    required this.totalCount,
    required this.offset,
    required this.perPage,
    required this.itemView,
    this.enabledPagination = true,
    this.reverse = false,
    required this.isHorizontal,
  });

  @override
  State<PaginatedListView> createState() => _PaginatedListViewState();
}

class _PaginatedListViewState extends State<PaginatedListView> {
  int? _offset;
  late List<int?> _offsetList;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _offset = widget.offset ?? 1;
    _offsetList = [_offset];

    widget.scrollController.addListener(() {
      if (widget.scrollController.position.pixels ==
              widget.scrollController.position.maxScrollExtent &&
          widget.totalCount != null &&
          !_isLoading &&
          widget.enabledPagination) {
        if (mounted) _paginate();
      }
    });
  }

  void _paginate() async {
    int pageSize = (widget.totalCount! / widget.perPage!).ceil();
    if (_offset! < pageSize && !_offsetList.contains(_offset! + 1)) {
      setState(() {
        _offset = _offset! + 1;
        _offsetList.add(_offset);
        _isLoading = true;
      });
      await widget.onPaginate(_offset);
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.itemView,
        if (_isLoading)
          const Padding(
            padding: EdgeInsets.all(10),
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
      ],
    );
  }
}
