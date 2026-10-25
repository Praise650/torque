import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/domain.dart';
import '../domain/repositories.dart';

class UserState extends Equatable {
  const UserState({this.user, this.loaded = false});

  final User? user;

  /// False until the first read from the database completes.
  final bool loaded;

  UnitSystem get unitSystem => user?.unitSystem ?? UnitSystem.imperial;
  ReminderSettings get reminders => user?.reminders ?? const ReminderSettings();

  @override
  List<Object?> get props => [user, loaded];
}

class UserCubit extends Cubit<UserState> {
  UserCubit(this._repo) : super(const UserState()) {
    _sub = _repo.watch().listen((u) => emit(UserState(user: u, loaded: true)));
  }

  final UserRepository _repo;
  late final StreamSubscription<User?> _sub;

  Future<void> save(User user) => _repo.save(user);

  Future<void> setUnitSystem(UnitSystem system) async {
    final u = state.user;
    if (u != null) await _repo.save(u.copyWith(unitSystem: system));
  }

  Future<void> updateReminders(ReminderSettings reminders) async {
    final u = state.user;
    if (u != null) await _repo.save(u.copyWith(reminders: reminders));
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
