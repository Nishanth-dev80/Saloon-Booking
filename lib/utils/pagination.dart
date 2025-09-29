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

    _offset = 1;
    _offsetList = [1];

    widget.scrollController.addListener(() {
      if (widget.scrollController.position.pixels ==
              widget.scrollController.position.maxScrollExtent &&
          widget.totalCount != null &&
          !_isLoading &&
          widget.enabledPagination) {
        if (mounted) {
          _paginate();
        }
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
      setState(() {
        _isLoading = false;
      });
    } else {
      if (_isLoading) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.offset != null) {
      _offset = widget.offset;
      _offsetList = [];
      for (int index = 1; index <= widget.offset!; index++) {
        _offsetList.add(index);
      }
    }
    return Column(
      children: [
        widget.reverse
            ? const SizedBox()
            : widget.isHorizontal
            ? Row(
              children: [
                widget.itemView,
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                SizedBox(width: 20),
              ],
            )
            : widget.itemView,
        ((widget.totalCount == null ||
                _offset! >= (widget.totalCount! / widget.perPage!).ceil() ||
                _offsetList.contains(_offset! + 1)))
            ? const SizedBox()
            : widget.isHorizontal
            ? const SizedBox()
            : const SizedBox(),
        widget.reverse ? widget.itemView : const SizedBox(),
      ],
    );
  }
}
