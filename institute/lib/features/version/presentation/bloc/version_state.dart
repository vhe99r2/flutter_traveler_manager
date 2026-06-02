part of 'version_bloc.dart';

@immutable
sealed class VersionState {}

final class VersionInitial extends VersionState {}
class GetAppVersionSuccess extends VersionState {
  final PackageInfo packageInfo;
  GetAppVersionSuccess(this.packageInfo);
  @override
  List<Object> get props => [packageInfo];
}

class VersionLoading extends VersionState {
  @override
  List<Object> get props => [];
}

class VersionFail extends VersionState {
  final Failure failure;
  VersionFail(this.failure);
  @override
  List<Object> get props => [failure];
}