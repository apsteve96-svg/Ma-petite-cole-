import '../models/learning_activity.dart';

class ActivityCatalog {
  const ActivityCatalog._();
  static const activities = <LearningActivity>[
    LearningActivity(id:'colors-01', title:'Les couleurs autour de moi', subtitle:'Reconnaître les couleurs', domain:'Éveil', emoji:'🎨', colorValue:0xFFF3E9FF, questions:[
      ActivityQuestion(prompt:'Quelle couleur a une banane mûre ?', choices:['Bleu','Jaune','Violet'], correctIndex:1),
      ActivityQuestion(prompt:'Quelle couleur voit-on sur une feuille de laitue ?', choices:['Vert','Rose','Noir'], correctIndex:0),
      ActivityQuestion(prompt:'Quelle couleur paraît le ciel par beau temps ?', choices:['Orange','Bleu','Marron'], correctIndex:1),
    ]),
    LearningActivity(id:'counting-01', title:'Je compte les objets', subtitle:'Compter de 1 à 5', domain:'Mathématiques', emoji:'🔢', colorValue:0xFFFFEEDB, questions:[
      ActivityQuestion(prompt:'Combien de mangues vois-tu ? 🥭 🥭', choices:['1','2','3'], correctIndex:1),
      ActivityQuestion(prompt:'Combien de poissons vois-tu ? 🐟 🐟 🐟', choices:['2','3','4'], correctIndex:1),
      ActivityQuestion(prompt:'Deux doigts et un doigt font combien ?', choices:['2','3','4'], correctIndex:1),
    ]),
    LearningActivity(id:'shapes-01', title:'Les formes', subtitle:'Observer et reconnaître', domain:'Mathématiques', emoji:'🔺', colorValue:0xFFE7F2FF, questions:[
      ActivityQuestion(prompt:'Quelle forme a trois côtés ?', choices:['Cercle','Triangle','Carré'], correctIndex:1),
      ActivityQuestion(prompt:'Quelle forme ressemble à une roue ?', choices:['Cercle','Rectangle','Triangle'], correctIndex:0),
      ActivityQuestion(prompt:'Combien de côtés a un carré ?', choices:['3','4','5'], correctIndex:1),
    ]),
    LearningActivity(id:'nature-01', title:'Les animaux', subtitle:'Découvrir les animaux', domain:'Découverte du monde', emoji:'🐘', colorValue:0xFFE5F4E7, questions:[
      ActivityQuestion(prompt:'Quel animal donne du lait ?', choices:['La vache','Le papillon','Le poisson'], correctIndex:0),
      ActivityQuestion(prompt:'Quel animal a une trompe ?', choices:['Le chat','L’éléphant','La poule'], correctIndex:1),
      ActivityQuestion(prompt:'Quel animal vit dans l’eau ?', choices:['Le poisson','Le mouton','Le cheval'], correctIndex:0),
    ]),
    LearningActivity(id:'daily-life-01', title:'Les bons gestes', subtitle:'Prendre soin de soi', domain:'Vie quotidienne', emoji:'🧼', colorValue:0xFFFFE8E8, questions:[
      ActivityQuestion(prompt:'Que faut-il faire avant de manger ?', choices:['Se laver les mains','Jouer dans la boue','Toucher le sol'], correctIndex:0),
      ActivityQuestion(prompt:'Avec quoi se brosse-t-on les dents ?', choices:['Une cuillère','Une brosse à dents','Un peigne'], correctIndex:1),
      ActivityQuestion(prompt:'Que fait-on quand on a soif ?', choices:['Boire de l’eau','Manger du sable','Fermer les yeux'], correctIndex:0),
    ]),
    LearningActivity(id:'letters-01', title:'J’écoute les sons', subtitle:'Découvrir les premières lettres', domain:'Langage', emoji:'🔤', colorValue:0xFFE1F3F1, questions:[
      ActivityQuestion(prompt:'Quel mot commence par le son « M » ?', choices:['Maison','Soleil','Bateau'], correctIndex:0),
      ActivityQuestion(prompt:'Quelle est la première lettre de « banane » ?', choices:['A','B','C'], correctIndex:1),
      ActivityQuestion(prompt:'Quel mot commence comme « papa » ?', choices:['Poule','Lune','Moto'], correctIndex:0),
    ]),
  ];
  static LearningActivity? byId(String id) {
    for (final activity in activities) { if (activity.id == id) return activity; }
    return null;
  }
}
