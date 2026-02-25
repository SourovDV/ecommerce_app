import 'package:ecommerce_app/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  Future<UserCredential> googleSignIn()async{
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(
      serverClientId: "323315037000-pv6vn2qikoirai039dm6me1vrkbvoes3.apps.googleusercontent.com",
    );
    try{
      final GoogleSignInAccount? googleUser =await googleSignIn.authenticate();
      if(googleUser == null){
        throw Exception("Google Sign In cancelled by user");
      }
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final credintial = GoogleAuthProvider.credential(
        idToken:googleAuth.idToken
      );
      return await FirebaseAuth.instance.signInWithCredential(credintial);

    }catch(e){
      throw Exception(e.toString());
    }
  }

  Future<UserCredential> google()async{
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(serverClientId: "323315037000-pv6vn2qikoirai039dm6me1vrkbvoes3.apps.googleusercontent.com");
    try{
      final GoogleSignInAccount? googleUser =await googleSignIn.authenticate();
      if(googleUser == null){
        throw Exception("Google Sign In cancelled by user");
      }
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);
      return await FirebaseAuth.instance.signInWithCredential(credential);
    }catch(e){
      return  throw Exception(e.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: Text("${user?.photoURL}"),),
      body: Center(
        child: ElevatedButton(
          onPressed: ()async{
            await google();
            setState(() {

            });
          },
          child: const Text("Google Sign In"),
        ),
      ),
    );
  }
  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.signOut();
  }
}
