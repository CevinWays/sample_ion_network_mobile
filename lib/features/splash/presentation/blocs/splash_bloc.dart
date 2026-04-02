import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ion_network_mobile/core/domain/failures/failure.dart';
import 'package:ion_network_mobile/features/splash/domain/entities/app_info.dart';
import 'package:ion_network_mobile/features/splash/domain/usecases/fetch_app_info_usecase.dart';

part 'splash_event.dart';
part 'splash_state.dart';

/// Bloc untuk mengatur state dari splash screen
@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(this._fetchAppInfoUseCase) : super(const SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
  }

  final FetchAppInfoUseCase _fetchAppInfoUseCase;

  /// Handler untuk event SplashStarted:
  /// 1. Emit loading
  /// 2. Panggil use case (fetch API via Dio)
  /// 3. Emit success atau failure sesuai hasil
  Future<void> _onSplashStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(const SplashLoading());

    final result = await _fetchAppInfoUseCase();

    result.fold(
      (failure) {
        switch (failure) {
          case ServerFailure():
            emit(SplashFailure(message: failure.message));
          case LocalFailure():
            emit(SplashFailure(message: failure.message));
          case UnauthorizedFailure():
            emit(SplashFailure(message: failure.message));
          case UnexpectedFailure():
            emit(SplashFailure(message: failure.message));
        }
      },
      (appInfo) => emit(SplashSuccess(appInfo: appInfo)),
    );
  }
}
