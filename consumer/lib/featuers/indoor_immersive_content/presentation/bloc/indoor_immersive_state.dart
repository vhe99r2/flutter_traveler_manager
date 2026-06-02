part of 'indoor_immersive_bloc.dart';

sealed class IndoorImmersiveState extends Equatable {
  const IndoorImmersiveState();
}

final class IndoorImmersiveInitial extends IndoorImmersiveState {
  @override
  List<Object> get props => [];
}
