import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsState {
  final String name;
  final String phone;
  final String city;
  final String bio;
  final String age;

  const SettingsState({
    required this.name,
    required this.phone,
    required this.city,
    required this.bio,
    required this.age,
  });

  SettingsState copyWith({
    String? name,
    String? phone,
    String? city,
    String? bio,
    String? age,
  }) {
    return SettingsState(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      bio: bio ?? this.bio,
      age: age ?? this.age,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
    : super(
        const SettingsState(
          name: 'سيد عبدالعزيز',
          phone: '01092563383',
          city: 'القاهرة',
          bio: 'Not Added',
          age: 'Not Added',
        ),
      );

  void updateName(String name) => emit(state.copyWith(name: name));
  void updatePhone(String phone) => emit(state.copyWith(phone: phone));
  void updateCity(String city) => emit(state.copyWith(city: city));
  void updateBio(String bio) => emit(state.copyWith(bio: bio));
  void updateAge(String age) => emit(state.copyWith(age: age));

  void clear() => emit(
    const SettingsState(name: '', phone: '', city: '', bio: '', age: ''),
  );
}
