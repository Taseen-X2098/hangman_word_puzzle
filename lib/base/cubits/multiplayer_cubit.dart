import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MultiplayerState extends Equatable {
  final bool isMultiplayer;
  final void Function(String char)? onPressed;
  final VoidCallback? onDeletePressed;

  const MultiplayerState({this.isMultiplayer = false, this.onPressed, this.onDeletePressed});

  @override
  List<Object?> get props => [isMultiplayer, onPressed, onDeletePressed];

  MultiplayerState copyWith({
    bool? isMultiplayer,
    void Function(String char)? onPressed,
    VoidCallback? onDeletePressed,
  }) {
    return MultiplayerState(
      isMultiplayer: isMultiplayer ?? this.isMultiplayer,
      onPressed: onPressed ?? this.onPressed,
      onDeletePressed: onDeletePressed ?? this.onDeletePressed,
    );
  }
}

class MultiplayerCubit extends Cubit<MultiplayerState> {
  MultiplayerCubit() : super(const MultiplayerState());

  void init({
    required void Function(String char) onClick,
    required VoidCallback onDelete,
  }) {
    emit(
      MultiplayerState(
        isMultiplayer: true,
        onPressed: onClick,
        onDeletePressed: onDelete,
      ),
    );
  }

  void setMultiplayer({required bool isMultiplayer}) {
    emit(state.copyWith(isMultiplayer: isMultiplayer));
  }
}
