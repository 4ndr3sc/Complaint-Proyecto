import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  // Aquí simulamos una llamada a API. Luego podrías usar http.post
  @override
  Future<User> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 2)); // Simulación
    if (email == "test@test.com" && password == "123456") {
      return UserModel(id: "1", email: email, name: "Usuario Pro");
    } else {
      throw Exception("Credenciales incorrectas");
    }
  }

  @override
  Future<User> register(String name, String email, String password) async {
    await Future.delayed(Duration(seconds: 2));
    return UserModel(id: "2", email: email, name: name);
  }
}