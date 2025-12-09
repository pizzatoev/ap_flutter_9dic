import 'package:ap_flutter_9dic/viewmodels/pelicula.viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PeliculaView extends StatelessWidget{
  const PeliculaView ({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final peliculaViewmodel = Provider.of<PeliculaViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Mis peliculas MVVM"),), //seccion de arriba
      body:  peliculaViewmodel.cargando? Center(child: CircularProgressIndicator(),):
          ListView.builder(
              itemBuilder: (context, index){
                final pelicula = peliculaViewmodel.Peliculas[index];
                return ListTile(title: Text("${pelicula.titulo}(${pelicula.anio})"),
                 subtitle: Text("${pelicula.director}, (${pelicula.genero}"),
                );
              },
          itemCount: peliculaViewmodel.Peliculas.length,
          )
        ,
      floatingActionButton: FloatingActionButton(onPressed: () {
        peliculaViewmodel.fetchPeliculas();
        },
        child: Icon(Icons.refresh),
    ),
    );
  }
}