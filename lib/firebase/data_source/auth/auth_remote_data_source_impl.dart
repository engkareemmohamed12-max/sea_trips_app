import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain/entities/request/auth/login/login_request.dart';
import '../../../../domain/entities/request/auth/register/register_request.dart';
import '../../../../domain/entities/response/auth/user.dart';
import '../../../data/data_sources/remote/auth/auth_remote_data_source.dart';

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSourceImpl(
      this._firebaseAuth,
      this._firestore,
      );

  @override
  Future<AuthResponse> login(LoginRequest loginRequest) async {

    final credential =
    await _firebaseAuth.signInWithEmailAndPassword(
      email: loginRequest.email!,
      password: loginRequest.password!,
    );

    final user = credential.user!;

    return AuthResponse(
      uid: user.uid,
      email: user.email!,
      name: user.displayName,
    );
  }

  @override
  Future<AuthResponse> register(
      RegisterRequest registerRequest) async {

    final credential =
    await _firebaseAuth.createUserWithEmailAndPassword(
      email: registerRequest.email!,
      password: registerRequest.password!,
    );

    final user = credential.user!;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .set({
      'name': registerRequest.name,
      'email': registerRequest.email,
      'phone': registerRequest.phone,
    });

    await user.updateDisplayName(registerRequest.name);

    return AuthResponse(
      uid: user.uid,
      email: user.email!,
      name: registerRequest.name,
    );
  }

  @override
  Future<AuthResponse> googleLogin() async {
    try {
      await GoogleSignIn.instance.initialize(
        serverClientId: '696791399346-e81irf6imsnbse46t6mu43vf7i8tgbkd.apps.googleusercontent.com',
      );

      final GoogleSignInAccount googleUser =
      await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential =
      await _firebaseAuth.signInWithCredential(credential);

      final user = userCredential.user!;

      final uid = user.uid;

      final doc = await _firestore
          .collection("users")
          .doc(uid)
          .get();

      if (!doc.exists) {
        await _firestore
            .collection("users")
            .doc(uid)
            .set({
          "uid": uid,
          "name": user.displayName ?? "",
          "email": user.email ?? "",
          "phone": "",
        });
      }

      return AuthResponse(
        uid: user.uid,
        email: user.email ?? "",
        name: user.displayName,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }
}