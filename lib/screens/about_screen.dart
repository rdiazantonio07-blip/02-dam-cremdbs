import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Directorio de usuarios',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        const Text(
          'Cada perfil empieza con un nombre. Recorre el directorio, '
          'descubre los avatares y consulta los datos de contacto '
          'de cada usuario desde su tarjeta.',
        ),
        const SizedBox(height: 8),
        const Text('Los perfiles son datos de prueba de DummyJSON.'),
        const SizedBox(height: 24),
        Text(
          'Equipo de desarrollo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        const Text('Antonio Rodas Diaz'),
        const Text('Giovanni Joel Estrella Chuc'),
        const Text('Daira Itzel Sosa Pech'),
        const Text('Sebastian Martinez Ballanes'),
        const Text('Jonathan Alexis Maldonado Ramirez'),
        const Text('Alan Daniel De la Cruz Loeza'),
        const Text('Habib Gonzalo Chable Ake'),
      ],
    );
  }
}