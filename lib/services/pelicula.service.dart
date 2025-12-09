
import '../models/pelicula.model.dart';

class PeliculaService{
  Future<List<Pelicula>> fetchPeliculas() async{
    await Future.delayed(Duration(seconds: 3));
    return[
      Pelicula("La Sociedad de la nieve", "J.A. Bayona", "Drama", 2023),
      Pelicula("Un vecno grunon", "Marc", "Drama", 2023),
      Pelicula("La viuda negra", "Carlos Sedes", "Drama", 2023),
    ];
  }
}