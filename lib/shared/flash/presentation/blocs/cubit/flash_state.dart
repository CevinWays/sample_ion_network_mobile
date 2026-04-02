part of 'flash_cubit.dart';

sealed class FlashState extends Equatable {
  const FlashState();

  const factory FlashState.disappeared() = FlashDisappeared;
  const factory FlashState.appeared({required String message}) = FlashAppeared;
}

class FlashDisappeared extends FlashState {
  const FlashDisappeared();

  @override
  List<Object?> get props => [];
}

class FlashAppeared extends FlashState {
  const FlashAppeared({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}
