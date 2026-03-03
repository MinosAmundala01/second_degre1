import 'dart:io';
import 'dart:math';

void main() {
  print("=== Résolution d'une équation du second degré ===");
  print("Équation : a·x² + b·x + c = 0\n");

  double a = saisirCoefficient('a');
  double b = saisirCoefficient('b');
  double c = saisirCoefficient('c');

  resoudreEquation(a, b, c);
}
double saisirCoefficient(String nom) {
  while (true) {
    stdout.write("Entrez la valeur de $nom : ");
    String? input = stdin.readLineSync();

    double? valeur = double.tryParse(input ?? '');

    if (valeur != null) {
      return valeur;
    } else {
      print("⚠️  Erreur : '$input' n'est pas un nombre valide. Veuillez réessayer.");
    }
  }
}
void resoudreEquation(double a, double b, double c) {
  print("\n--- Calcul pour a=$a, b=$b, c=$c ---");
  if (a == 0) {
    print("⚠️  Le coefficient 'a' est nul : l'équation n'est plus du second degré.");
    
    if (b == 0) {
      if (c == 0) {
        print("→ L'équation est 0 = 0 : tout réel est solution.");
      } else {
        print("→ Pas de solution (contradiction : $c = 0).");
      }
    } else {
      double x = -c / b;
      print("→ Équation linéaire (bx + c = 0) :");
      print("→ La solution est x = ${x.toStringAsFixed(4)}");
    }
    return;
  }

  double delta = (b * b) - (4 * a * c);

  print("Discriminant Δ = b² - 4ac = ${delta.toStringAsFixed(4)}");

  if (delta > 0) {
    double sqrtDelta = sqrt(delta);
    double x1 = (-b + sqrtDelta) / (2 * a);
    double x2 = (-b - sqrtDelta) / (2 * a);
    
    print("\n✅ Deux racines réelles distinctes :");
    print("x1 = ${x1.toStringAsFixed(4)}");
    print("x2 = ${x2.toStringAsFixed(4)}");
    
  } else if (delta == 0) {
    double x = -b / (2 * a);
    
    print("\n✅ Une racine réelle double (racine unique) :");
    print("x = ${x.toStringAsFixed(4)}");
    
  } else {
    print("\n❌ Pas de racine réelle (discriminant négatif)");
    print("→ Les solutions sont complexes (non réelles dans ℝ)");
  }
}


