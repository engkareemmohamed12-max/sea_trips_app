class AuthResponse{

  final String uid ;
  final String email ;
  final String? name ;

  const AuthResponse({
    required this.uid ,
    required this.email,
    this.name
});

}