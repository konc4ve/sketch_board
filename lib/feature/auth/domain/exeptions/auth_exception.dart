abstract class AuthException implements Exception {
  final String message;
  AuthException(this.message);
}

class EmptyUserNameException extends AuthException {
  EmptyUserNameException() : super('Пожалуйста введите ваше Имя');
}

class InvalidEmailException extends AuthException {
  InvalidEmailException() : super('Неверный формат электронной почты');
}

class InvalidCredentialException extends AuthException {
  InvalidCredentialException() : super('Неверные учетные данные');
}

class UnknownAuthException extends AuthException {
  UnknownAuthException() : super('Неизвестная ошибка');
}

class UserAlreadyExistException extends AuthException {
  UserAlreadyExistException()
    : super('Пользователь с таким email уже существует');
}

class UserNotFoundException extends AuthException {
  UserNotFoundException()
    : super('Пользователь не найден');
}

class ChannelErrorException extends AuthException {
  ChannelErrorException() : super('Пожалуйста заполните все поля');
}
