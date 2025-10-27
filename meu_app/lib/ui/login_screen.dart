import 'package:flutter/material.dart';
import 'package:meu_app/ui/styles/colors.dart';


//class: MOLDE para criar objetos| StatelessWidget diz que essa tela não muda sozinha.
class LoginScreen extends StatelessWidget {
  //É o nome do WIDGET | é uma etiqueta de identificação
  //super.key é como um RG - server para identificar ela caso existam outras parecidas
  const LoginScreen({super.key});
  // "vou reescrever um métodos que ja existe na classe pai(StatelessWidget)"
  @override
  //Build é o arquito | Widget e o tipo de dado que oflutter desenha
  //TUDO É WIDGET | context e o "mapa" do app, que indica onde essa tela está.
  Widget build(BuildContext context) {
    return  Scaffold(
    body: Stack(
      children: [
        Image.asset("assets/images/banner.png"),
        Align(
          alignment: Alignment.bottomLeft,
          child: Image.asset("assets/images/stars.png")),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            //sempre o eixo principal e vertical, sempre o mainAxisAlignment diz como voce quer distribuir
            //os widgets nesses eixo, centro da vertical
            mainAxisAlignment: MainAxisAlignment.center,
            //Eixo horizontal/transversal
          
          
            children:<Widget> [
              const SizedBox(height: 128),
              Image.asset("assets/images/logo.png",
              width: 160,
              height: 100,
              ),
              Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32), 
                  const Text("Sistema de Gestão Contas",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 37,
                  ),
                  ),
                  TextFormField(
                    decoration: const InputDecoration(
                      label: Text("E-mail"),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      label: Text("Senha"),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed:(){
                      Navigator.pushReplacementNamed(context,"home");
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        AppColor.orange,
                        )
                    ),
                   child: const Text("Entrar",
                   style:TextStyle(color:Colors.black)
                   ),
                   ),
                ],
              )
            ]
            ),
        ),
      ],
    ),
      );
  }
}