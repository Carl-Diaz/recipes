import 'package:flutter/material.dart';

class Recipes extends StatelessWidget {
  List<dynamic> info_general;
  Recipes({super.key, required this.info_general});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) => GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, "/details", arguments:{
            "nombre":info_general[index]["name"],
            "imagen":info_general[index]["image"]
          } );
        },
        child:
         Card(
           child: Column(
             children: [
               Padding(
                padding: EdgeInsetsGeometry.all(12),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(12),
                  child: FadeInImage(
                    placeholder: AssetImage("assets/loading.jpg"), 
                    image: NetworkImage(info_general[index]["image"]),
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.fill,
                    ),
                ),),
                Text(info_general[index]["name"])
             ],
           ),
         ),
      ),
      itemCount: info_general.length,
    );
  }
}
