import '../models/learning_activity.dart';

class ActivityCatalog {
  const ActivityCatalog._();
  static const activities = <LearningActivity>[
    LearningActivity(id:'colors-01', title:'Les couleurs autour de moi', subtitle:'Reconnaître les couleurs', domain:'Éveil', emoji:'🎨', colorValue:0xFFF3E9FF, questions:[
      ActivityQuestion(prompt:'Quelle couleur a une banane mûre ?', illustration:'banana', choices:['Bleue','Jaune','Violette'], correctIndex:1, choiceIllustrations:['banana-blue','banana-yellow','banana-purple'], explanation:'Une banane mûre est généralement jaune. Bravo, tu as reconnu sa couleur !'),
      ActivityQuestion(prompt:'Quelle couleur voit-on sur une feuille de laitue ?', illustration:'leaf', choices:['Vert','Rose','Noir'], correctIndex:0),
      ActivityQuestion(prompt:'Quelle couleur paraît le ciel par beau temps ?', illustration:'sky', choices:['Orange','Bleu','Marron'], correctIndex:1),
    ]),
    LearningActivity(id:'counting-01', title:'Je compte les objets', subtitle:'Compter de 1 à 5', domain:'Mathématiques', emoji:'🔢', colorValue:0xFFFFEEDB, questions:[
      ActivityQuestion(prompt:'Combien de mangues vois-tu ? 🥭 🥭', illustration:'mango', choices:['1','2','3'], correctIndex:1),
      ActivityQuestion(prompt:'Combien de poissons vois-tu ? 🐟 🐟 🐟', illustration:'fish', choices:['2','3','4'], correctIndex:1),
      ActivityQuestion(prompt:'Deux doigts et un doigt font combien ?', illustration:'hands', choices:['2','3','4'], correctIndex:1),
    ]),
    LearningActivity(id:'shapes-01', title:'Les formes', subtitle:'Observer et reconnaître', domain:'Mathématiques', emoji:'🔺', colorValue:0xFFE7F2FF, questions:[
      ActivityQuestion(prompt:'Quelle forme a trois côtés ?', illustration:'triangle', choices:['Cercle','Triangle','Carré'], correctIndex:1),
      ActivityQuestion(prompt:'Quelle forme ressemble à une roue ?', illustration:'circle', choices:['Cercle','Rectangle','Triangle'], correctIndex:0),
      ActivityQuestion(prompt:'Combien de côtés a un carré ?', illustration:'square', choices:['3','4','5'], correctIndex:1),
    ]),
    LearningActivity(id:'nature-01', title:'Les animaux', subtitle:'Découvrir les animaux', domain:'Découverte du monde', emoji:'🐘', colorValue:0xFFE5F4E7, questions:[
      ActivityQuestion(prompt:'Quel animal donne du lait ?', illustration:'cow', choices:['La vache','Le papillon','Le poisson'], correctIndex:0),
      ActivityQuestion(prompt:'Quel animal a une trompe ?', illustration:'elephant', choices:['Le chat','L’éléphant','La poule'], correctIndex:1),
      ActivityQuestion(prompt:'Quel animal vit dans l’eau ?', illustration:'fish', choices:['Le poisson','Le mouton','Le cheval'], correctIndex:0),
    ]),
    LearningActivity(id:'daily-life-01', title:'Les bons gestes', subtitle:'Prendre soin de soi', domain:'Vie quotidienne', emoji:'🧼', colorValue:0xFFFFE8E8, questions:[
      ActivityQuestion(prompt:'Que faut-il faire avant de manger ?', illustration:'soap', choices:['Se laver les mains','Jouer dans la boue','Toucher le sol'], correctIndex:0),
      ActivityQuestion(prompt:'Avec quoi se brosse-t-on les dents ?', illustration:'toothbrush', choices:['Une cuillère','Une brosse à dents','Un peigne'], correctIndex:1),
      ActivityQuestion(prompt:'Que fait-on quand on a soif ?', illustration:'water', choices:['Boire de l’eau','Manger du sable','Fermer les yeux'], correctIndex:0),
    ]),
    LearningActivity(id:'letters-01', title:'J’écoute les sons', subtitle:'Découvrir les premières lettres', domain:'Langage', emoji:'🔤', colorValue:0xFFE1F3F1, questions:[
      ActivityQuestion(prompt:'Quel mot commence par le son « M » ?', illustration:'letter', choices:['Maison','Soleil','Bateau'], correctIndex:0),
      ActivityQuestion(prompt:'Quelle est la première lettre de « banane » ?', illustration:'letter', choices:['A','B','C'], correctIndex:1),
      ActivityQuestion(prompt:'Quel mot commence comme « papa » ?', illustration:'letter', choices:['Poule','Lune','Moto'], correctIndex:0),
    ]),
    LearningActivity(id:'numbers-02', title:'Les nombres jusqu’à 10', subtitle:'Compter et comparer', domain:'Mathématiques', emoji:'🔟', colorValue:0xFFFFF0D9, questions:[
      ActivityQuestion(prompt:'Combien font 4 doigts et 1 doigt ?', illustration:'hands', choices:['4','5','6'], correctIndex:1),
      ActivityQuestion(prompt:'Quel nombre vient après 6 ?', illustration:'number', choices:['5','7','9'], correctIndex:1),
      ActivityQuestion(prompt:'Quel groupe contient le plus de fruits ? 🍎🍎🍎 ou 🍎🍎', illustration:'apple', choices:['Le premier groupe','Le deuxième groupe','Ils sont égaux'], correctIndex:0),
    ]),
    LearningActivity(id:'alphabet-02', title:'Je découvre l’alphabet', subtitle:'Reconnaître les lettres', domain:'Langage', emoji:'🔠', colorValue:0xFFE8E8FF, questions:[
      ActivityQuestion(prompt:'Quelle lettre commence le mot « Lune » ?', illustration:'letter', choices:['L','M','S'], correctIndex:0),
      ActivityQuestion(prompt:'Quelle lettre vient après A ?', illustration:'letter', choices:['C','B','D'], correctIndex:1),
      ActivityQuestion(prompt:'Quel mot commence par la lettre P ?', illustration:'letter', choices:['Pomme','École','Soleil'], correctIndex:0),
    ]),
    LearningActivity(id:'body-01', title:'Mon corps', subtitle:'Nommer les parties du corps', domain:'Découverte du monde', emoji:'🧒', colorValue:0xFFFFE8EF, questions:[
      ActivityQuestion(prompt:'Avec quelle partie du corps entend-on ?', illustration:'ear', choices:['Les oreilles','Les genoux','Les mains'], correctIndex:0),
      ActivityQuestion(prompt:'Combien avons-nous de mains ?', illustration:'hands', choices:['Une','Deux','Trois'], correctIndex:1),
      ActivityQuestion(prompt:'Avec quoi voit-on ?', illustration:'eye', choices:['Les yeux','Le nez','Les pieds'], correctIndex:0),
    ]),
    LearningActivity(id:'fruits-01', title:'Les fruits et les aliments', subtitle:'Reconnaître ce que l’on mange', domain:'Découverte du monde', emoji:'🍉', colorValue:0xFFE6F5E7, questions:[
      ActivityQuestion(prompt:'Lequel est un fruit ?', illustration:'mango', choices:['La mangue','La chaise','Le cahier'], correctIndex:0),
      ActivityQuestion(prompt:'Quel aliment est souvent orange ?', illustration:'carrot', choices:['La carotte','Le lait','Le pain'], correctIndex:0),
      ActivityQuestion(prompt:'Que faut-il faire avant de manger un fruit ?', illustration:'apple', choices:['Le laver','Le jeter par terre','Le cacher'], correctIndex:0),
    ]),
    LearningActivity(id:'patterns-01', title:'Je continue les suites', subtitle:'Observer et trouver ce qui vient après', domain:'Logique', emoji:'🧩', colorValue:0xFFE5F1FF, questions:[
      ActivityQuestion(prompt:'🔴 🔵 🔴 🔵 … Quelle couleur vient ensuite ?', illustration:'pattern', choices:['Rouge','Vert','Jaune'], correctIndex:0),
      ActivityQuestion(prompt:'🐱 🐶 🐱 🐶 … Quel animal vient ensuite ?', illustration:'cat', choices:['Chat','Poisson','Oiseau'], correctIndex:0),
      ActivityQuestion(prompt:'1, 2, 1, 2, … Quel nombre vient ensuite ?', illustration:'number', choices:['1','3','4'], correctIndex:0),
    ]),
    LearningActivity(id:'hygiene-02', title:'Je prends soin de moi', subtitle:'Les habitudes du quotidien', domain:'Vie quotidienne', emoji:'🪥', colorValue:0xFFFFE9E0, questions:[
      ActivityQuestion(prompt:'Quand faut-il se brosser les dents ?', illustration:'toothbrush', choices:['Le matin et le soir','Une fois par semaine','Jamais'], correctIndex:0),
      ActivityQuestion(prompt:'Que fait-on après être allé aux toilettes ?', illustration:'hands', choices:['On se lave les mains','On court sans rien faire','On mange'], correctIndex:0),
      ActivityQuestion(prompt:'Quel geste aide à rester propre ?', illustration:'bath', choices:['Prendre un bain ou une douche','Garder les mains sales','Ne jamais changer de vêtements'], correctIndex:0),
    ]),
  ];
  static LearningActivity? byId(String id) {
    for (final activity in activities) { if (activity.id == id) return activity; }
    return null;
  }
}
