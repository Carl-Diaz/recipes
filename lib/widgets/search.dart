import 'package:flutter/material.dart';

class Search extends SearchDelegate {
  List buscar;
  Search({required this.buscar});
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [Text("")];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    // TODO: implement buildLeading
    return IconButton(
      onPressed: () => close(context, null),
      icon: Icon(Icons.arrow_back_ios),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final resultado = buscar
        .where(
          (receta) => receta["name"].toString().toLowerCase().contains(
            query.toLowerCase(),
          ),
        )
        .toList();
    return _crearResultados(resultado);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final resultado = buscar
        .where(
          (receta) => receta["name"].toString().toLowerCase().contains(
            query.toLowerCase(),
          ),
        )
        .toList();
    return _crearResultados(resultado);
  }

  Widget _crearResultados(List<dynamic> resultado) {
    return ListView.builder(
      itemBuilder: (context, index) => GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            "/details",
            arguments: {
              "nombre": resultado[index]["name"],
              "imagen": resultado[index]["image"],
            },
          );
        },
        child: Card(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(12),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(12),
                  child: FadeInImage(
                    placeholder: AssetImage("assets/loading.jpg"),
                    image: NetworkImage(resultado[index]["image"]),
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Text(resultado[index]["name"]),
            ],
          ),
        ),
      ),
      itemCount: resultado.length,
    );
  }
}
