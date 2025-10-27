//importando a bibibliteca dart linguagem do flutter
import 'package:flutter/material.dart';
import 'package:meu_app/ui/home_screen.dart';
import './ui/login_screen.dart';


void main() {
 runApp(const BancoDouroApp());
}
//Widget sem estado, ou seja: ele não muda depois de desenhado na tela
//Exemplo:logo de um app, ele não muda sozinho é sempre igual.
class BancoDouroApp extends StatelessWidget{
  const BancoDouroApp({super.key});

  @override
  Widget build(BuildContext context) {
    //contêiner raiz de un app, gerencio tema, navegação e ro
    //se eu coloco const no materialApp: eu torno ele constante, mas o conteudo 
    //dentro dele não é 100% constante.
   return  MaterialApp(
    routes: {
      "login": (context) => const LoginScreen(),
      "home": (context) => HomeScreen(),
    },
    initialRoute: "login",
   );
 
  }

}