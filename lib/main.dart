import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'constants/app_colors.dart';
import 'models/proverbe.dart';
import 'services/proverbe_service.dart';
import 'widgets/proverbe_card.dart';

void main() {
  runApp(const ProverbesAfricainsApp());
}

class ProverbesAfricainsApp extends StatelessWidget {
  const ProverbesAfricainsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Proverbes Africains',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.light,
        ),
        // Police uniforme pour toute l'application
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Roboto'),
          displayMedium: TextStyle(fontFamily: 'Roboto'),
          displaySmall: TextStyle(fontFamily: 'Roboto'),
          headlineLarge: TextStyle(fontFamily: 'Roboto'),
          headlineMedium: TextStyle(fontFamily: 'Roboto'),
          headlineSmall: TextStyle(fontFamily: 'Roboto'),
          titleLarge: TextStyle(fontFamily: 'Roboto'),
          titleMedium: TextStyle(fontFamily: 'Roboto'),
          titleSmall: TextStyle(fontFamily: 'Roboto'),
          bodyLarge: TextStyle(fontFamily: 'Roboto'),
          bodyMedium: TextStyle(fontFamily: 'Roboto'),
          bodySmall: TextStyle(fontFamily: 'Roboto'),
          labelLarge: TextStyle(fontFamily: 'Roboto'),
          labelMedium: TextStyle(fontFamily: 'Roboto'),
          labelSmall: TextStyle(fontFamily: 'Roboto'),
        ),
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Page d'accueil avec les deux boutons
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Image de l'Afrique
                Container(
                  height: 200,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 24),
                  child: Image.asset(
                    'assets/image.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.blackWithOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.public,
                            size: 80,
                            color: Colors.white70,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Titre principal
                Text(
                  'Sagesse Africaine',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            offset: const Offset(2, 2),
                            blurRadius: 4,
                            color: AppColors.blackWithOpacity(0.3),
                          ),
                        ],
                      ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Découvrez la sagesse des leaders africains',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                        shadows: [
                          Shadow(
                            offset: const Offset(1, 1),
                            blurRadius: 2,
                            color: AppColors.blackWithOpacity(0.3),
                          ),
                        ],
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 64),

                // Bouton Leaders Burkinabè
                SizedBox(
                  width: double.infinity,
                  height: 80,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProverbeScreen(
                            typeProverbe: TypeProverbe.burkinabe,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.flag, size: 32),
                    label: Text(
                      'Leaders Burkinabè',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBrown,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 6,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Bouton Autres Leaders Africains
                SizedBox(
                  width: double.infinity,
                  height: 80,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProverbeScreen(
                            typeProverbe: TypeProverbe.autres,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.public, size: 32),
                    label: Text(
                      'Autres Leaders Africains',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondaryBrown,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Enum pour distinguer le type de proverbes
enum TypeProverbe {
  burkinabe,
  autres,
}

/// Page d'affichage des proverbes
class ProverbeScreen extends StatefulWidget {
  final TypeProverbe typeProverbe;

  const ProverbeScreen({
    super.key,
    required this.typeProverbe,
  });

  @override
  State<ProverbeScreen> createState() => _ProverbeScreenState();
}

class _ProverbeScreenState extends State<ProverbeScreen> {
  final ProverbeService _proverbeService = ProverbeService();
  late Proverbe _proverbeActuel;
  late List<Proverbe> _proverbes;

  @override
  void initState() {
    super.initState();
    // Charger les proverbes selon le type choisi
    List<Proverbe> proverbesBruts = widget.typeProverbe == TypeProverbe.burkinabe
        ? _getProverbesBurkinabe()
        : _getProverbesAutres();

    // Supprimer les doublons basés sur le texte exact
    _proverbes = _removeDuplicates(proverbesBruts);

    if (_proverbes.isEmpty) {
      throw StateError('Aucun proverbe disponible');
    }

    _proverbeActuel = _proverbeService.getRandomProverbe(_proverbes);
  }

  /// Supprime les proverbes en double basés sur le texte exact et l'auteur
  List<Proverbe> _removeDuplicates(List<Proverbe> proverbes) {
    final Map<String, Proverbe> uniqueProverbes = {};
    
    for (final proverbe in proverbes) {
      // Utiliser le texte ET l'auteur en minuscules et sans espaces superflus comme clé
      // Cela permet de garder les proverbes avec le même texte mais des auteurs différents
      final key = '${proverbe.texte.toLowerCase().trim()}|${proverbe.auteur.toLowerCase().trim()}';
      
      // Garder seulement le premier proverbe avec ce texte ET cet auteur
      if (!uniqueProverbes.containsKey(key)) {
        uniqueProverbes[key] = proverbe;
      }
    }
    
    return uniqueProverbes.values.toList();
  }

  /// Liste des proverbes burkinabè
  List<Proverbe> _getProverbesBurkinabe() {
    return const [
      // Capitaine Ibrahim Traoré
      Proverbe(
        texte: "Patriotisme, intégrité et solidarité sont les fondements de la Révolution.",
        auteur: "Capitaine Ibrahim Traoré",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Forger le Burkinabè NOUVEAU dans le cadre de la RÉVOLUTION PROGRESSISTE POPULAIRE.",
        auteur: "Capitaine Ibrahim Traoré",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Nous voulons regarder d'autres horizons, parce que nous voulons des partenariats gagnant-gagnant.",
        auteur: "Capitaine Ibrahim Traoré",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Nous ne pouvons pas tenir des élections si les insurgés ne sont pas repoussés et la situation sécuritaire améliorée.",
        auteur: "Capitaine Ibrahim Traoré",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Un Burkina Faso libre et intègre, une vision soutenue par le peuple dans toutes ses composantes.",
        auteur: "Capitaine Ibrahim Traoré",
        origine: "Burkina Faso",
      ),
      
      // Capitaine Isidore Noel Thomas Sankara
      Proverbe(
        texte: "L'esclave qui n'est pas capable d'assumer sa révolte ne mérite pas qu'on s'apitoie sur son sort.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "On ne peut pas tuer les idées.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Là où il y a l'oppression, il y a résistance.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "La patrie ou la mort, nous vaincrons !",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Produisons et consommons burkinabè.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Un militaire sans formation politique est un criminel en puissance.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "L'impérialisme est le système d'exploitation des peuples par les peuples.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "La révolution est et doit rester l'œuvre consciente des masses populaires.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Celui qui te nourrit te contrôle.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Nous devons choisir entre le champagne pour quelques-uns et l'eau potable pour tous.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "La révolution et la liberté d'expression vont de pair.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Nous devons apprendre à vivre africain. C'est la seule façon de vivre libre et digne.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "L'armée populaire est l'école du peuple.",
        auteur: "Capitaine Isidore Noel Thomas Sankara",
        origine: "Burkina Faso",
      ),
      
      // Joseph Ki-Zerbo
      Proverbe(
        texte: "On ne développe pas, on se développe.",
        auteur: "Joseph Ki-Zerbo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "La culture est le moteur du développement.",
        auteur: "Joseph Ki-Zerbo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Dormir sur la natte des autres, c'est accepter de rêver les rêves des autres.",
        auteur: "Joseph Ki-Zerbo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "L'Afrique n'est pas pauvre, elle est mal gérée.",
        auteur: "Joseph Ki-Zerbo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Le développement sans identité est une impasse.",
        auteur: "Joseph Ki-Zerbo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Quand on ne sait pas où l'on va, il faut se souvenir d'où l'on vient.",
        auteur: "Joseph Ki-Zerbo",
        origine: "Burkina Faso",
      ),
      
      // Norbert Zongo
      Proverbe(
        texte: "Le pire des analphabètes, c'est l'analphabète politique.",
        auteur: "Norbert Zongo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Le silence face à l'injustice est une complicité.",
        auteur: "Norbert Zongo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Écrire, c'est refuser de se taire.",
        auteur: "Norbert Zongo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "La peur n'empêche pas la mort, elle empêche la vie.",
        auteur: "Norbert Zongo",
        origine: "Burkina Faso",
      ),
      Proverbe(
        texte: "Le journaliste ne doit pas être un griot du pouvoir.",
        auteur: "Norbert Zongo",
        origine: "Burkina Faso",
      ),
      
      // Laurent Bado
      Proverbe(
        texte: "Un peuple sans mémoire est un peuple sans avenir.",
        auteur: "Laurent Bado",
        origine: "Burkina Faso",
      ),
      
      // Bala Sakandé
      Proverbe(
        texte: "La démocratie n'est pas un cadeau, elle se conquiert.",
        auteur: "Bala Sakandé",
        origine: "Burkina Faso",
      ),
      
      // Roch Marc Christian Kaboré
      Proverbe(
        texte: "Le Burkina Faso se construit dans l'unité et la cohésion sociale.",
        auteur: "Roch Marc Christian Kaboré",
        origine: "Burkina Faso",
      ),
      
      // Michel Kafando
      Proverbe(
        texte: "La paix durable passe par la justice et la vérité.",
        auteur: "Michel Kafando",
        origine: "Burkina Faso",
      ),
      
      // Zéphirin Diabré
      Proverbe(
        texte: "Le changement commence par l'exemplarité des dirigeants.",
        auteur: "Zéphirin Diabré",
        origine: "Burkina Faso",
      ),
      
      // Larlé Naaba Tigré
      Proverbe(
        texte: "Un peuple qui respecte ses valeurs ne peut être vaincu.",
        auteur: "Larlé Naaba Tigré",
        origine: "Burkina Faso",
      ),
      
      // Simon Compaoré
      Proverbe(
        texte: "Le développement local est la base du développement national.",
        auteur: "Simon Compaoré",
        origine: "Burkina Faso",
      ),
    ];
  }

  /// Liste des autres proverbes africains
  List<Proverbe> _getProverbesAutres() {
    return const [
      // Amadou Hampâté Bâ - Le Sage de l'Afrique
      Proverbe(
        texte: "En Afrique, quand un vieillard meurt, c'est une bibliothèque qui brûle.",
        auteur: "Amadou Hampâté Bâ",
        origine: "Mali",
      ),
      Proverbe(
        texte: "La parole est un trésor, mais le silence est d'or.",
        auteur: "Amadou Hampâté Bâ",
        origine: "Mali",
      ),
      Proverbe(
        texte: "Celui qui ne sait pas d'où il vient ne peut savoir où il va.",
        auteur: "Amadou Hampâté Bâ",
        origine: "Mali",
      ),

      // Ahmadou Kourouma
      Proverbe(
        texte: "L'Afrique doit écrire sa propre histoire avec ses propres mots.",
        auteur: "Ahmadou Kourouma",
        origine: "Côte d'Ivoire",
      ),
      Proverbe(
        texte: "La vérité n'a pas de frontières, elle appartient à tous ceux qui la cherchent.",
        auteur: "Ahmadou Kourouma",
        origine: "Côte d'Ivoire",
      ),

      // Fatou Diome
      Proverbe(
        texte: "Impossible de grandir sans comprendre d'où l'on vient.",
        auteur: "Fatou Diome",
        origine: "Sénégal",
      ),
      Proverbe(
        texte: "L'exil n'est pas une destination, c'est un passage vers la compréhension de soi.",
        auteur: "Fatou Diome",
        origine: "Sénégal",
      ),
      Proverbe(
        texte: "Notre identité se construit dans le dialogue entre nos racines et nos rêves.",
        auteur: "Fatou Diome",
        origine: "Sénégal",
      ),

      // Alain Foka
      Proverbe(
        texte: "Un peuple sans histoire est un monde sans âme.",
        auteur: "Alain Foka",
        origine: "Cameroun",
      ),
      Proverbe(
        texte: "L'histoire n'est pas écrite par les vainqueurs, mais par ceux qui se souviennent.",
        auteur: "Alain Foka",
        origine: "Cameroun",
      ),
      Proverbe(
        texte: "Connaître son passé, c'est éclairer son avenir.",
        auteur: "Alain Foka",
        origine: "Cameroun",
      ),

      // Nelson Mandela
      Proverbe(
        texte: "Être libre, ce n'est pas seulement se débarrasser de ses chaînes, c'est vivre en respectant et en promouvant la liberté des autres.",
        auteur: "Nelson Mandela",
        origine: "Afrique du Sud",
      ),
      Proverbe(
        texte: "L'éducation est l'arme la plus puissante pour changer le monde.",
        auteur: "Nelson Mandela",
        origine: "Afrique du Sud",
      ),

      // Kwame Nkrumah
      Proverbe(
        texte: "L'Afrique doit s'unir.",
        auteur: "Kwame Nkrumah",
        origine: "Ghana",
      ),
      Proverbe(
        texte: "Le néocolonialisme est la dernière étape de l'impérialisme.",
        auteur: "Kwame Nkrumah",
        origine: "Ghana",
      ),

      // Modibo Keïta
      Proverbe(
        texte: "Un peuple qui ne contrôle pas son économie n'est pas libre.",
        auteur: "Modibo Keïta",
        origine: "Mali",
      ),

      // Patrice Lumumba
      Proverbe(
        texte: "L'histoire dira un jour son mot, mais ce ne sera pas l'histoire qu'on enseignera à Bruxelles, Paris ou Washington.",
        auteur: "Patrice Lumumba",
        origine: "RDC",
      ),
      Proverbe(
        texte: "L'Afrique écrira sa propre histoire.",
        auteur: "Patrice Lumumba",
        origine: "RDC",
      ),

      // Félix Houphouët-Boigny
      Proverbe(
        texte: "La paix n'est pas un mot, c'est un comportement.",
        auteur: "Félix Houphouët-Boigny",
        origine: "Côte d'Ivoire",
      ),

      // Cheikh Anta Diop
      Proverbe(
        texte: "Un peuple qui ne connaît pas son passé, son histoire et sa culture ressemble à un arbre sans racines.",
        auteur: "Cheikh Anta Diop",
        origine: "Sénégal",
      ),

      // Julius Nyerere
      Proverbe(
        texte: "Le développement commence par l'homme, pas par l'argent.",
        auteur: "Julius Nyerere",
        origine: "Tanzanie",
      ),

      // Nnamdi Azikiwe
      Proverbe(
        texte: "Il est préférable d'échouer dans l'originalité que de réussir dans l'imitation.",
        auteur: "Nnamdi Azikiwe",
        origine: "Nigeria",
      ),
      Proverbe(
        texte: "Le leadership véritable est le service du peuple.",
        auteur: "Nnamdi Azikiwe",
        origine: "Nigeria",
      ),

      // Nelson Mandela - citations supplémentaires
      Proverbe(
        texte: "Après avoir gravi une grande colline, on découvre qu'il y a encore beaucoup d'autres collines à gravir.",
        auteur: "Nelson Mandela",
        origine: "Afrique du Sud",
      ),
      Proverbe(
        texte: "Je ne perds jamais : soit je gagne, soit j'apprends.",
        auteur: "Nelson Mandela",
        origine: "Afrique du Sud",
      ),
      Proverbe(
        texte: "La pauvreté n'est pas naturelle, elle est créée par l'homme et peut être éliminée par les actions des êtres humains.",
        auteur: "Nelson Mandela",
        origine: "Afrique du Sud",
      ),

      // Cheikh Anta Diop - citations supplémentaires
      Proverbe(
        texte: "L'avenir appartient à ceux qui ont la plus longue mémoire.",
        auteur: "Cheikh Anta Diop",
        origine: "Sénégal",
      ),
      Proverbe(
        texte: "Un peuple sans conscience historique est un peuple mort.",
        auteur: "Cheikh Anta Diop",
        origine: "Sénégal",
      ),

      // Léopold Sédar Senghor
      Proverbe(
        texte: "L'émotion est nègre comme la raison est hellène.",
        auteur: "Léopold Sédar Senghor",
        origine: "Sénégal",
      ),
      Proverbe(
        texte: "La culture est au début et à la fin du développement.",
        auteur: "Léopold Sédar Senghor",
        origine: "Sénégal",
      ),

      // Kwame Nkrumah - citation supplémentaire
      Proverbe(
        texte: "L'indépendance du Ghana n'a de sens que si elle est liée à la libération totale de l'Afrique.",
        auteur: "Kwame Nkrumah",
        origine: "Ghana",
      ),
      Proverbe(
        texte: "Nous préférons l'autonomie dangereuse à la servitude tranquille.",
        auteur: "Kwame Nkrumah",
        origine: "Ghana",
      ),

      // Patrice Lumumba - citation supplémentaire
      Proverbe(
        texte: "L'Afrique écrira sa propre histoire et elle sera au nord et au sud du Sahara.",
        auteur: "Patrice Lumumba",
        origine: "RDC",
      ),
      Proverbe(
        texte: "Sans dignité, il n'y a pas de liberté ; sans justice, il n'y a pas de dignité.",
        auteur: "Patrice Lumumba",
        origine: "RDC",
      ),

      // Julius Nyerere - citation supplémentaire
      Proverbe(
        texte: "Le développement est une question de personnes, pas de choses.",
        auteur: "Julius Nyerere",
        origine: "Tanzanie",
      ),
      Proverbe(
        texte: "Le but du socialisme africain est la dignité humaine.",
        auteur: "Julius Nyerere",
        origine: "Tanzanie",
      ),

      // Robert Mugabe
      Proverbe(
        texte: "L'Afrique pour les Africains.",
        auteur: "Robert Mugabe",
        origine: "Zimbabwe",
      ),

      // Félix Houphouët-Boigny - citation supplémentaire
      Proverbe(
        texte: "Le dialogue est l'arme des forts.",
        auteur: "Félix Houphouët-Boigny",
        origine: "Côte d'Ivoire",
      ),

      // Frantz Fanon
      Proverbe(
        texte: "Chaque génération doit, dans une relative opacité, découvrir sa mission, la remplir ou la trahir.",
        auteur: "Frantz Fanon",
        origine: "Martinique / Afrique",
      ),

      // Chinua Achebe
      Proverbe(
        texte: "Tant que les lions n'auront pas leurs propres historiens, les histoires de chasse glorifieront toujours le chasseur.",
        auteur: "Chinua Achebe",
        origine: "Nigeria",
      ),
      Proverbe(
        texte: "Le monde est comme un masque dansant : pour bien le voir, il faut bouger avec lui.",
        auteur: "Chinua Achebe",
        origine: "Nigeria",
      ),

      // Samora Machel
      Proverbe(
        texte: "La lutte continue.",
        auteur: "Samora Machel",
        origine: "Mozambique",
      ),
      Proverbe(
        texte: "La libération ne se mendie pas, elle se conquiert.",
        auteur: "Samora Machel",
        origine: "Mozambique",
      ),

      // Jomo Kenyatta
      Proverbe(
        texte: "Notre peuple a le droit de gouverner sa propre terre.",
        auteur: "Jomo Kenyatta",
        origine: "Kenya",
      ),

      // Gamal Abdel Nasser
      Proverbe(
        texte: "La liberté politique n'a de sens que si elle est accompagnée de la justice sociale.",
        auteur: "Gamal Abdel Nasser",
        origine: "Égypte",
      ),

      // Amílcar Cabral
      Proverbe(
        texte: "La culture est l'arme la plus puissante dans la lutte pour la libération.",
        auteur: "Amílcar Cabral",
        origine: "Guinée-Bissau / Cap-Vert",
      ),
    ];
  }

  /// Génère un nouveau proverbe avec feedback haptique
  void _genererNouveauProverbe() {
    // Feedback haptique léger
    HapticFeedback.lightImpact();

    setState(() {
      _proverbeActuel = _proverbeService.getRandomProverbe(
        _proverbes,
        exclude: _proverbeActuel,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.typeProverbe == TypeProverbe.burkinabe
              ? 'Leaders Burkinabè'
              : 'Autres Leaders Africains',
        ),
        backgroundColor: AppColors.primaryBrown,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                // Carte contenant le proverbe
                ProverbeCard(proverbe: _proverbeActuel),
                const Spacer(flex: 1),
                const SizedBox(height: 24),

                // Bouton pour générer un nouveau proverbe
                ElevatedButton.icon(
                  onPressed: _genererNouveauProverbe,
                  icon: const Icon(Icons.refresh, size: 24),
                  label: Text(
                    'Nouveau proverbe',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primaryBrown,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: const BorderSide(
                        color: AppColors.primaryBrown,
                        width: 2,
                      ),
                    ),
                    elevation: 4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
