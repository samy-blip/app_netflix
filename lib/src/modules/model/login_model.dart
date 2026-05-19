//classe
class LoginModal{
  final String email;
  final String password;
  final bool rememberMe;

//toda classe tem construtor
  const LoginModal({
    required this.email,
    required this.password,
    required this.rememberMe
  });


  bool get isValid{
    return email.trim().isEmpty && password.trim().length >= 8;
  } 
  //classe preparada para um Banco de Dados!!
  //isto é um objeto dart. Precisa converter este objeto para um documento json

  Map<String, dynamic> toMap(){
    return{
      'email': email,
      'password': password,
      'rememberMe': rememberMe
    };
  }


  factory LoginModal.fromMap(Map<String, dynamic> map){
    return LoginModal(
      email: map['email']??'', 
      password: map['password']??'', 
      rememberMe: map['rememberMe']??false
    );
  }
}