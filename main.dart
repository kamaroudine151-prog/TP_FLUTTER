import 'dart:io';
import 'dictionnaire.dart';
import 'partie.dart'; // contient aussi l'enum ResultatEssai

// Classe du Mot Secret a deviner 

class MotSecret {
  // Declaration du mot complet et des lettres deja trouver le Set evite les doublon
  final String _mot;
  final Set<String> _lettresTrouvees = {};

  // Creation du constructeur permetant de converti les mots en majuscule
  MotSecret(String mot) : _mot = mot.toUpperCase();

  // Utulisation de getter pour stocker la longueur du mot  et le mot complet
  int get longueur => _mot.length;
  String get motComplet => _mot;

  // Verifie si le mot contient la lettre donner
  bool contient(String lettre) => _mot.contains(lettre.toUpperCase());

  // Reveler une lettre
  bool relever(String lettre){
    final l = lettre.toUpperCase();
    if (!_mot.contains(l)) return false;
    _lettresTrouvees.add(l);
    return true;
  }

  bool get estTrouver => _mot.split('').every((c) => _lettresTrouvees.contains(c));

  // Affichage du mot masquer
  String get affichage => _mot 
    .split('') 
    .map((c) => _lettresTrouvees.contains(c) ? c : '_')
    .join(' ');

}

//Partie 4:main (interface console)

// ===================== DEFINITIONS =====================

// 7 dessins : l'indice correspond au nombre d'erreurs (0 à 6).
// Le r devant les ''' = chaîne "brute" : le \ est lu tel quel.
const List<String> dessins = [
  r'''
  +---+
  |   |
      |
      |
      |
      |
=========''',
  r'''
  +---+
  |   |
  O   |
      |
      |
      |
=========''',
  r'''
  +---+
  |   |
  O   |
  |   |
      |
      |
=========''',
  r'''
  +---+
  |   |
  O   |
 /|   |
      |
      |
=========''',
  r'''
  +---+
  |   |
  O   |
 /|\  |
      |
      |
=========''',
  r'''
  +---+
  |   |
  O   |
 /|\  |
 /    |
      |
=========''',
  r'''
  +---+
  |   |
  O   |
 /|\  |
 / \  |
      |
=========''',
];

// Affiche l'état courant de la partie
void afficherEtat(Partie partie) {
  print('');
  print(dessins[partie.erreurs]);
  print('');
  print('Mot : ${partie.affichageMot}');
  print('Lettres jouées : ${partie.lettresJouees.join(', ')}');
  print('Erreurs restantes : ${partie.erreursRestantes}');
}

// Affiche un message selon le résultat de proposer()
void afficherResultat(ResultatEssai resultat) {
  switch (resultat) {
    case ResultatEssai.bonne:
      print('Bravo, la lettre est dans le mot !');
      break;
    case ResultatEssai.mauvaise:
      print('Raté, cette lettre n\'est pas dans le mot.');
      break;
    case ResultatEssai.dejaJouee:
      print('Vous avez déjà joué cette lettre.');
      break;
    case ResultatEssai.invalide:
      print('Saisie invalide : entrez UNE seule lettre de A à Z.');
      break;
  }
}

// Lit une ligne au clavier. Retourne null si le flux est fermé (Ctrl+D / Ctrl+Z)
String? lireSaisie(String invite) {
  stdout.write(invite);
  return stdin.readLineSync();
}

// Pose la question "Rejouer ?" et retourne true si la réponse est oui
bool demanderRejouer() {
  final reponse = lireSaisie('\nRejouer ? (o/n) : ');
  if (reponse == null) return false;
  final r = reponse.trim().toLowerCase();
  return r == 'o' || r == 'oui';
}

// Déroule UNE partie complète
void jouerUnePartie(Partie partie) {
  while (!partie.terminee) {
    afficherEtat(partie);

    final saisie = lireSaisie('Proposez une lettre : ');

    if (saisie == null) {
      print('\nEntrée fermée, fin du programme.');
      exit(0);
    }
    if (saisie.trim().isEmpty) {
      print('Saisie vide, essayez encore.');
      continue; // retourne au début de la boucle, sans appeler proposer()
    }

    final resultat = partie.proposer(saisie.trim());
    afficherResultat(resultat);
  }

  // Fin de partie
  print('');
  print(dessins[partie.erreurs]);
  if (partie.gagne) {
    print('\nFélicitations, vous avez gagné ! Le mot était : ${partie.solution}');
  } else {
    print('\nPerdu ! Le mot était : ${partie.solution}');
  }
}

// ===================== UTILISATION =====================

void main() {
  print('=== JEU DU PENDU ===');

  bool rejouer = true;
  while (rejouer) {                      // boucle externe : rejouer
    final partie = Partie(Dictionnaire());
    jouerUnePartie(partie);              // boucle de partie
    rejouer = demanderRejouer();
  }

  print("Merci d'avoir joué. À bientôt !");
}