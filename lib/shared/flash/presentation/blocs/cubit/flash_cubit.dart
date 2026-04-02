import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'flash_state.dart';

/// Cubit untuk menampilkan pesan flash/snackbar dari mana saja dalam app
@injectable
class FlashCubit extends Cubit<FlashState> {
  FlashCubit() : super(const FlashState.disappeared());

  void show(String message) {
    emit(FlashState.appeared(message: message));
  }

  void hide() {
    emit(const FlashState.disappeared());
  }
}
