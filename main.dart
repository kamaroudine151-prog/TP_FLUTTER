
import 'dart:math';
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


class Dictionnaire {
  final List<String> _mots;
  final Random _random = Random();

  // Liste optionnelle : si on n'en donne pas, on utilise celle par défaut
  Dictionnaire([List<String>? mots])
      : _mots = mots ??
            [
              'programmation',
              'ordinateur',
              'algorithme',
              'clavier',
              'variable',
              'fonction',
              'application',
              'internet',
            ];

  // Tire un indice au hasard et retourne le mot correspondant
  String motAleatoire() => _mots[_random.nextInt(_mots.length)];
}