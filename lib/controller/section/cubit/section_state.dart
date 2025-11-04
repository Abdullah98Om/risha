part of 'section_cubit.dart';

sealed class SectionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SectionInitialState extends SectionState {
  SectionInitialState();
}

class SectionLoadedState extends SectionState {
  final List<List<SectionModel>> sections;
  final List<SectionModel> allSections;
  final int currentPage;
  final SectionModel selectSection;

  SectionLoadedState(
      this.allSections, this.sections, this.currentPage, this.selectSection);
  @override
  List<Object> get props => [sections, allSections, currentPage, selectSection];
}

class SectionEmptyState extends SectionState {
  SectionEmptyState();
}
