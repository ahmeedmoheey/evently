import 'package:evently/screens/authentication/login_screen.dart';
import 'package:evently/screens/authentication/register_screen.dart';
import 'package:go_router/go_router.dart';
import '../screens/authentication/reset_pass.dart';

class RoutesManager{
  static const kRegister = "/register";
  static const kResetPass = "/resetPass";
  static final  router = GoRouter(routes: [
    GoRoute(path: "/",builder: (context, state) => LoginScreen(),),
    GoRoute(path: kRegister,builder: (context, state) => RegisterScreen(),),
    GoRoute(path: kResetPass,builder: (context, state) => ResetPass(),),
  ]);
}