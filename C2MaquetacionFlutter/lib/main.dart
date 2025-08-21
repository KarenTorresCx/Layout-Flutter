import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          color: const Color.fromARGB(62, 131, 131, 189),
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              TitleSection(),
              SizedBox(height: 16),
              ImageSection(),
              SizedBox(height: 16),
              InfoSection(),
              SizedBox(height: 16),
              ActionButtons(),
              SizedBox(height: 16),
              DescriptionSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Flutter Layout Demo',
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      textAlign: TextAlign.center,
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Image(
      image: NetworkImage(
        'https://media.tacdn.com/media/attractions-splice-spp-674x446/0b/22/50/3d.jpg',
      ),
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}

class InfoSection extends StatelessWidget {
  const InfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Caño Cristales',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Parque Nacional Natural Sierra en el municipio de La Macarena, Meta',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        Row(
          children: const [
            Icon(Icons.star, color: Color.fromARGB(239, 252, 144, 2)),
            SizedBox(width: 4),
            Text('34', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            Icon(Icons.call, color: Color.fromARGB(255, 123, 67, 255)),
            Text(
              'CALL',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 123, 67, 255),
              ),
            ),
          ],
        ),
        Column(
          children: [
            Icon(Icons.route, color: Color.fromARGB(255, 123, 67, 255)),
            Text(
              'ROUTE',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 123, 67, 255),
              ),
            ),
          ],
        ),
        Column(
          children: [
            Icon(Icons.share, color: Color.fromARGB(255, 123, 67, 255)),
            Text(
              'SHARE',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 123, 67, 255),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Caño Cristales es un río de Colombia que está ubicado en la sierra de la Macarena, en el municipio del mismo nombre, en el departamento del Meta. Ha sido denominado «el río de los dioses», «el río de los siete colores», «el arco iris que se derritió» e, incluso, «el río más hermoso del mundo»,ya que en su fondo se reproducen plantas acuáticas que con la exposición al sol cambian de color en un proceso que va desde el verde hasta un rojo intenso. Esto produce el efecto visual de estar frente a un río de seis colores: rojo, amarillo y verde, por las plantas; negro, por el agua de selva que baja por allí; azul, por el reflejo del cielo; y blanco, por la espuma formada por las caídas de agua.',
      style: TextStyle(fontSize: 12),
      textAlign: TextAlign.justify,
    );
  }
}
