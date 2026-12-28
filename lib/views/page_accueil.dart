import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});

  final RedacteurController _controller = RedacteurController();

  @override
  Widget build(BuildContext context) {
    const primaryPink = Color(0xFFC2185B);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        backgroundColor: primaryPink,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RedacteurInfoPage(controller: _controller),
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: primaryPink),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Magazine Infos',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: _controller),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: _controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1000',
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 220,
              color: Colors.pink[50],
              alignment: Alignment.center,
              child: const Icon(Icons.newspaper, size: 48),
            ),
          ),
          const SectionTitre(
            titre: 'Bienvenue au Magazine Infos',
            sousTitre: 'Votre magazine numérique, votre source d’inspiration',
          ),
          const SectionTexte(
            description:
                'Magazine Infos est bien plus qu’un simple magazine d’informations : '
                'actualités, culture, sciences et gestion éditoriale synchronisées en temps réel.',
          ),
          SectionIcone(
            onTel: () => _showSnack(context, 'Contact : +229 00 00 00 00'),
            onMail: () => _showSnack(context, 'Email : redaction@magazineinfos.app'),
            onPartage: () => _showSnack(context, 'Lien du magazine copié.'),
          ),
          const SectionService(
            imageUrls: [
              'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=600',
              'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=600',
            ],
          ),
        ],
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
