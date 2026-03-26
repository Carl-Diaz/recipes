import 'package:flutter/material.dart';
import 'package:prueba_ejemplo/provider/app_provider.dart';
import 'package:prueba_ejemplo/widgets/filter_tag_widget.dart';
import 'package:prueba_ejemplo/widgets/search.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  List? _recetasBusqueda;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recipes"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              if (_recetasBusqueda != null) {
                showSearch(
                  context: context,
                  delegate: Search(buscar: _recetasBusqueda!),
                );
              }
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: FutureBuilder(
          future: AppProvider.getApi(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final recipes = snapshot.data!["recipes"];
              _recetasBusqueda = recipes;
              return TagFilterWidget(recipes: recipes);
            }
            return  Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}