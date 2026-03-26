import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> info_recipes =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Scaffold(
      appBar: AppBar(
        title: Text(info_recipes["nombre"])
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              FadeInImage(
                placeholder: AssetImage("assets/loading.jpg"), 
                image: NetworkImage(info_recipes["imagen"])
              )
            ],
          ),
        ),
        );
  }
}
