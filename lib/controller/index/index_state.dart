part of 'index_cubit.dart';

sealed class IndexState extends Equatable {
  final Widget selectedWidget;
  final String selectedTitle;
  final int selectedPage;
  const IndexState(
      {required this.selectedTitle,
      required this.selectedWidget,
      required this.selectedPage});

  @override
  List<Object> get props => [selectedWidget, selectedTitle, selectedPage];
}

final class IndexChangePageState extends IndexState {
  const IndexChangePageState(
      {required super.selectedTitle,
      required super.selectedWidget,
      required super.selectedPage});
}
