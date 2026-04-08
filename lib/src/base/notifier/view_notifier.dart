import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../base_state/view_state.dart';

/*
1. 首次进来显示loadding，第二次就系那是refresh的动画
2. 错误也是首次进来发生错误才显示，第二次就toast
*/
class ViewStateNotifier<T> extends StateNotifier<ViewState<T>> {
  ViewStateNotifier({
    required this.loadData,
  }) : super(const ViewState.idle()) {
    init();
  }

  final Future<T?> Function() loadData;

  void init() {
    loadPageData(false);
  }

  Future<void> loadPageData(bool isRefresh) async {
    try {
      if (!isRefresh) {
        state = const ViewState.loading();
      }
      final item = await loadData();
      if (item != null) {
        state = ViewState.ready(item);
      } else {
        state = const ViewState.error(error: 'is empty');
      }
    } catch (e) {
      state = ViewState.error(error: e.toString(), object: e);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
