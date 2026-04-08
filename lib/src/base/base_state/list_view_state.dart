import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_view_state.freezed.dart';

@freezed
class ListViewState<T> with _$ListViewState<T> {
  const factory ListViewState.loading() = ListLoading;
  const factory ListViewState.empty() = Empty;
  const factory ListViewState.ready(List<T> items) = ListReady;
  const factory ListViewState.error({required String error, Object? object}) =
      ListError;
}
