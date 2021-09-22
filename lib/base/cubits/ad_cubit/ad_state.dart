part of 'ad_cubit.dart';

enum AdStateType { inProgress, loaded, failed }
enum AdUnitState { inProgress, loaded, failed }

class AdState extends Equatable {
  final AdStateType type;
  final AdUnitState bannerAdState;

  const AdState._({required this.type, required this.bannerAdState});

  const AdState.inProgress({this.bannerAdState = AdUnitState.inProgress})
      : type = AdStateType.inProgress;
  const AdState.loaded({this.bannerAdState = AdUnitState.inProgress})
      : type = AdStateType.loaded;
  const AdState.failed({this.bannerAdState = AdUnitState.inProgress})
      : type = AdStateType.loaded;
      
  @override
  List<Object> get props => [bannerAdState];

  AdState copyWith({
    AdStateType? type,
    AdUnitState? bannerAdState,
  }) {
    return AdState._(
      type: type ?? this.type,
      bannerAdState: bannerAdState ?? this.bannerAdState,
    );
  }
}
