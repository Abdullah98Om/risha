import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../model/community/community_model.dart';
import '../../../servicies/community_services.dart';

part 'community_state.dart';

class CommunityCubit extends Cubit<CommunityState> {
  final CommunityServices _communityServices;
  CommunityCubit(this._communityServices) : super(CommunityInitialState()) {
    getCommunities();
  }

  bool hasMore = true;
  bool isLoading = false;
  int currentPage = 1;
  int? nextPage;
  int? previousPage;
  int pagesCount = 0;
  int ordersCount = 0;
  getCommunities() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    final response = await _communityServices.getCommunities(page: currentPage);
    response.fold((fuaild) {
      emit(CommunityErrorState(message: fuaild.message));
    }, (list) {
      if (list.isEmpty) {
        emit(CommunityEmptyState());
      } else {
        List<CommunityModel> newCommunities = list[0] as List<CommunityModel>;
        final existingCommunities = state is CommunityLoadedState
            ? (state as CommunityLoadedState).communties
            : [];

        final List<CommunityModel> allCommunities = [...existingCommunities];
        for (var com in newCommunities) {
          if (!allCommunities.any((p) => p.id == com.id)) {
            allCommunities.add(com);
          }
        }
        pagesCount = list[1];
        ordersCount = list[2] ?? 0;
        nextPage = list[3];
        previousPage = list.length > 4 ? list[4] : null;

        hasMore = nextPage != null;
        if (nextPage != null) currentPage = nextPage!;
        emit(CommunityLoadedState(communties: allCommunities));
      }
    });
    isLoading = false;
  }
}
