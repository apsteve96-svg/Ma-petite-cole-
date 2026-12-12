import '../models/learning_activity.dart';

class ActivityCatalog {
  const ActivityCatalog._();
  static const activities = <LearningActivity>[
    LearningActivity(id:'colors-01', title:'Les couleurs autour de moi', subtitle:'Reconnaître les couleurs', domain:'Éveil', emoji:'🎨', colorValue:0xFFF3E9FF, questions:[
      ActivityQuestion(prompt:'Quelle couleur a une banane mûre ?', illustration:'banana', choices:['Bleue','Jaune','Violette'], correctIndex:1, choiceIllustrations:['banana-blue','banana-yellow','banana-purple'], explanation:'Une banane mûre est généralement jaune. Bravo, tu as reconnu sa couleur !'),
      ActivityQuestion(prompt:'Quelle couleur voit-on sur une feuille de laitue ?', illustration:'leaf', choices:['Verte','Rose','Noire'], correctIndex:0, choiceIllustrations:['color-green','color-pink','color-black'], explanation:'La laitue est verte. Regarde la belle couleur verte !'),
      ActivityQuestion(prompt:'Quelle couleur paraît le ciel par beau temps ?', illustration:'sky', choices:['Orange','Bleu','Marron'], correctIndex:1, choiceIllustrations:['color-orange','color-blue','color-brown'], explanation:'Quand il fait beau, le ciel paraît souvent bleu.'),
    ]),
    LearningActivity(id:'counting-01', title:'Je compte les objets', subtitle:'Compter de 1 à 5', domain:'Mathématiques', emoji:'🔢', colorValue:0xFFFFEEDB, questions:[
      ActivityQuestion(prompt:'Combien de mangues vois-tu ?', illustration:'mango-pair', choices:['1','2','3'], correctIndex:1, choiceIllustrations:['count-one','count-two','count-three'], explanation:'Comptons ensemble : une mangue, deux mangues. Il y en a deux !'),
      ActivityQuestion(prompt:'Combien de poissons vois-tu ?', illustration:'fish-trio', choices:['2','3','4'], correctIndex:1, choiceIllustrations:['count-two','count-three','count-four'], explanation:'Un, deux, trois ! Il y a trois poissons.'),
      ActivityQuestion(prompt:'Deux doigts et un doigt font combien ?', illustration:'hands', choices:['2','3','4'], correctIndex:1, choiceIllustrations:['count-two','count-three','count-four']),
    ]),
    LearningActivity(id:'shapes-01', title:'Les formes', subtitle:'Observer et reconnaître', domain:'Mathématiques', emoji:'🔺', colorValue:0xFFE7F2FF, questions:[
      ActivityQuestion(prompt:'Quelle forme a trois côtés ?', illustration:'triangle', choices:['Cercle','Triangle','Carré'], correctIndex:1, choiceIllustrations:['circle','triangle','square'], explanation:'Le triangle a trois côtés. Suis ses trois côtés avec ton doigt !'),
      ActivityQuestion(prompt:'Quelle forme ressemble à une roue ?', illustration:'circle', choices:['Cercle','Rectangle','Triangle'], correctIndex:0, choiceIllustrations:['circle','rectangle-shape','triangle']),
      ActivityQuestion(prompt:'Combien de côtés a un carré ?', illustration:'square', choices:['3','4','5'], correctIndex:1, choiceIllustrations:['count-three','count-four','count-five']),
    ]),
    LearningActivity(id:'nature-01', title:'Les animaux', subtitle:'Découvrir les animaux', domain:'Découverte du monde', emoji:'🐘', colorValue:0xFFE5F4E7, questions:[
      ActivityQuestion(prompt:'Quel animal donne du lait ?', illustration:'cow', choices:['La vache','Le papillon','Le poisson'], correctIndex:0, choiceIllustrations:['cow','butterfly','fish'], explanation:'La vache donne du lait. Meuh !'),
      ActivityQuestion(prompt:'Quel animal a une trompe ?', illustration:'elephant', choices:['Le chat','L’éléphant','La poule'], correctIndex:1, choiceIllustrations:['cat','elephant','chicken'], explanation:'C’est l’éléphant qui a une grande trompe !'),
      ActivityQuestion(prompt:'Quel animal vit dans l’eau ?', illustration:'fish', choices:['Le poisson','Le mouton','Le cheval'], correctIndex:0, choiceIllustrations:['fish','sheep','horse'], explanation:'Le poisson vit dans l’eau et nage avec ses nageoires.'),
    ]),
    LearningActivity(id:'daily-life-01', title:'Les bons gestes', subtitle:'Prendre soin de soi', domain:'Vie quotidienne', emoji:'🧼', colorValue:0xFFFFE8E8, questions:[
      ActivityQuestion(prompt:'Que faut-il faire avant de manger ?', illustration:'soap', choices:['Se laver les mains','Jouer dans la boue','Toucher le sol'], correctIndex:0, choiceIllustrations:['hands','mud','sand']),
      ActivityQuestion(prompt:'Avec quoi se brosse-t-on les dents ?', illustration:'toothbrush', choices:['Une cuillère','Une brosse à dents','Un peigne'], correctIndex:1, choiceIllustrations:['spoon','toothbrush','comb']),
      ActivityQuestion(prompt:'Que fait-on quand on a soif ?', illustration:'water', choices:['Boire de l’eau','Manger du sable','Fermer les yeux'], correctIndex:0, choiceIllustrations:['water','sand','sleepy']),
    ]),
    LearningActivity(id:'letters-01', title:'J’écoute les sons', subtitle:'Découvrir les premières lettres', domain:'Langage', emoji:'🔤', colorValue:0xFFE1F3F1, questions:[
      ActivityQuestion(prompt:'Quel mot commence par le son « M » ?', illustration:'letter-m', choices:['Maison','Soleil','Bateau'], correctIndex:0, choiceIllustrations:['house','sun','boat'], explanation:'Maison commence par le son M. Écoute : Mmm… maison. Bravo !'),
      ActivityQuestion(prompt:'Quelle est la première lettre de « banane » ?', illustration:'letter-b', choices:['A','B','C'], correctIndex:1, choiceIllustrations:['letter-a','letter-b','letter-c']),
      ActivityQuestion(prompt:'Quel mot commence comme « papa » ?', illustration:'letter-p', choices:['Poule','Lune','Moto'], correctIndex:0, choiceIllustrations:['chicken','moon','motorbike']),
    ]),
    LearningActivity(id:'numbers-02', title:'Les nombres jusqu’à 10', subtitle:'Compter et comparer', domain:'Mathématiques', emoji:'🔟', colorValue:0xFFFFF0D9, questions:[
      ActivityQuestion(prompt:'Combien font 4 doigts et 1 doigt ?', illustration:'hands', choices:['4','5','6'], correctIndex:1, choiceIllustrations:['count-four','count-five','count-six']),
      ActivityQuestion(prompt:'Quel nombre vient après 6 ?', illustration:'number-after-six', choices:['5','7','9'], correctIndex:1, choiceIllustrations:['digit-five','digit-seven','digit-nine']),
      ActivityQuestion(prompt:'Quel groupe contient le plus de fruits ? 🍎🍎🍎 ou 🍎🍎', illustration:'fruit-group-three', choices:['Le premier groupe','Le deuxième groupe','Ils sont égaux'], correctIndex:0, choiceIllustrations:['fruit-group-three','fruit-group-two','fruit-group-equal']),
    ]),
    LearningActivity(id:'alphabet-02', title:'Je découvre l’alphabet', subtitle:'Reconnaître les lettres', domain:'Langage', emoji:'🔠', colorValue:0xFFE8E8FF, questions:[
      ActivityQuestion(prompt:'Quelle lettre commence le mot « Lune » ?', illustration:'letter-l', choices:['L','M','S'], correctIndex:0, choiceIllustrations:['letter-l','letter-m','letter-s']),
      ActivityQuestion(prompt:'Quelle lettre vient après A ?', illustration:'letter-b', choices:['C','B','D'], correctIndex:1, choiceIllustrations:['letter-c','letter-b','letter-d']),
      ActivityQuestion(prompt:'Quel mot commence par la lettre P ?', illustration:'letter-p', choices:['Pomme','École','Soleil'], correctIndex:0, choiceIllustrations:['apple','school','sun']),
    ]),
    LearningActivity(id:'body-01', title:'Mon corps', subtitle:'Nommer les parties du corps', domain:'Découverte du monde', emoji:'🧒', colorValue:0xFFFFE8EF, questions:[
      ActivityQuestion(prompt:'Avec quelle partie du corps entend-on ?', illustration:'ear', choices:['Les oreilles','Les genoux','Les mains'], correctIndex:0, choiceIllustrations:['ear','knee','hands']),
      ActivityQuestion(prompt:'Combien avons-nous de mains ?', illustration:'hands', choices:['Une','Deux','Trois'], correctIndex:1, choiceIllustrations:['one-hand','two-hands','three-hands']),
      ActivityQuestion(prompt:'Avec quoi voit-on ?', illustration:'eye', choices:['Les yeux','Le nez','Les pieds'], correctIndex:0, choiceIllustrations:['eye','nose','feet']),
    ]),
    LearningActivity(id:'fruits-01', title:'Les fruits et les aliments', subtitle:'Reconnaître ce que l’on mange', domain:'Découverte du monde', emoji:'🍉', colorValue:0xFFE6F5E7, questions:[
      ActivityQuestion(prompt:'Lequel est un fruit ?', illustration:'mango', choices:['La mangue','La chaise','Le cahier'], correctIndex:0, choiceIllustrations:['mango','chair','book']),
      ActivityQuestion(prompt:'Quel aliment est souvent orange ?', illustration:'carrot', choices:['La carotte','Le lait','Le pain'], correctIndex:0, choiceIllustrations:['carrot','milk','bread']),
      ActivityQuestion(prompt:'Que faut-il faire avant de manger un fruit ?', illustration:'apple', choices:['Le laver','Le jeter par terre','Le cacher'], correctIndex:0, choiceIllustrations:['water','ground','covered-fruit']),
    ]),
    LearningActivity(id:'patterns-01', title:'Je continue les suites', subtitle:'Observer et trouver ce qui vient après', domain:'Logique', emoji:'🧩', colorValue:0xFFE5F1FF, questions:[
      ActivityQuestion(prompt:'🔴 🔵 🔴 🔵 … Quelle couleur vient ensuite ?', illustration:'pattern', choices:['Rouge','Vert','Jaune'], correctIndex:0, choiceIllustrations:['color-red','color-green','color-yellow']),
      ActivityQuestion(prompt:'🐱 🐶 🐱 🐶 … Quel animal vient ensuite ?', illustration:'cat', choices:['Chat','Poisson','Oiseau'], correctIndex:0, choiceIllustrations:['cat','fish','bird']),
      ActivityQuestion(prompt:'1, 2, 1, 2, … Quel nombre vient ensuite ?', illustration:'number-sequence-1212', choices:['1','3','4'], correctIndex:0, choiceIllustrations:['digit-one','digit-three','digit-four']),
    ]),
    LearningActivity(id:'hygiene-02', title:'Je prends soin de moi', subtitle:'Les habitudes du quotidien', domain:'Vie quotidienne', emoji:'🪥', colorValue:0xFFFFE9E0, questions:[
      ActivityQuestion(prompt:'Quand faut-il se brosser les dents ?', illustration:'toothbrush', choices:['Le matin et le soir','Une fois par semaine','Jamais'], correctIndex:0, choiceIllustrations:['sunrise','calendar','never-sign']),
      ActivityQuestion(prompt:'Que fait-on après être allé aux toilettes ?', illustration:'hands', choices:['On se lave les mains','On court sans rien faire','On mange'], correctIndex:0, choiceIllustrations:['hands','run','meal']),
      ActivityQuestion(prompt:'Quel geste aide à rester propre ?', illustration:'bath', choices:['Prendre un bain ou une douche','Garder les mains sales','Ne jamais changer de vêtements'], correctIndex:0, choiceIllustrations:['bath','mud','clothes']),
    ]),
    LearningActivity(id:'emotions-01', title:'Je reconnais les émotions', subtitle:'Comprendre les expressions du visage', domain:'Émotions et vie sociale', emoji:'😊', colorValue:0xFFFFE8EF, questions:[
      ActivityQuestion(prompt:'Quel visage montre la joie ?', illustration:'emotion-happy', choices:['Content','Triste','Étonné'], correctIndex:0, choiceIllustrations:['emotion-happy','emotion-sad','emotion-surprised'], explanation:'Ce visage sourit. Il est content et joyeux !'),
      ActivityQuestion(prompt:'Quel visage semble triste ?', illustration:'emotion-sad', choices:['Content','Triste','Surpris'], correctIndex:1, choiceIllustrations:['emotion-happy','emotion-sad','emotion-surprised'], explanation:'Quand on est triste, on peut avoir envie de pleurer. On peut en parler à un adulte.'),
      ActivityQuestion(prompt:'Que peux-tu faire si un ami est triste ?', illustration:'hands', choices:['Le consoler','Se moquer de lui','Le pousser'], correctIndex:0, explanation:'Tu peux lui parler doucement, lui demander ce qui ne va pas et prévenir un adulte si besoin.', choiceIllustrations:['hug','shout','push']),
    ]),
    LearningActivity(id:'transport-01', title:'Je découvre les transports', subtitle:'Reconnaître les moyens de déplacement', domain:'Découverte du monde', emoji:'🚌', colorValue:0xFFE7F2FF, questions:[
      ActivityQuestion(prompt:'Quel véhicule transporte beaucoup de passagers ?', illustration:'vehicle-bus', choices:['Le bus','Le vélo','La brouette'], correctIndex:0, choiceIllustrations:['vehicle-bus','vehicle-bike','wheelbarrow'], explanation:'Le bus peut transporter plusieurs personnes.'),
      ActivityQuestion(prompt:'Quel véhicule avance avec des pédales ?', illustration:'vehicle-bike', choices:['La voiture','Le vélo','Le bateau'], correctIndex:1, choiceIllustrations:['vehicle-car','vehicle-bike','boat'], explanation:'On pédale avec les jambes pour faire avancer le vélo.'),
      ActivityQuestion(prompt:'Dans quoi peut-on voyager sur la route avec sa famille ?', illustration:'vehicle-car', choices:['Une voiture','Un avion','Un bateau'], correctIndex:0, choiceIllustrations:['vehicle-car','airplane','boat'], explanation:'La voiture roule sur la route. En voiture, on attache sa ceinture !'),
    ]),
    LearningActivity(id:'weather-01', title:'Le temps qu’il fait', subtitle:'Observer le soleil, les nuages et la pluie', domain:'Découverte du monde', emoji:'🌦️', colorValue:0xFFFFF0D9, questions:[
      ActivityQuestion(prompt:'Que voit-on dans le ciel quand il fait beau ?', illustration:'sun', choices:['Le soleil','La pluie','La nuit'], correctIndex:0, choiceIllustrations:['sun','weather-rain','night-sky'], explanation:'Le soleil éclaire et réchauffe la journée.'),
      ActivityQuestion(prompt:'Que peut-on utiliser quand il pleut ?', illustration:'weather-rain', choices:['Un parapluie','Des lunettes de soleil','Un éventail'], correctIndex:0, explanation:'Le parapluie nous aide à rester au sec sous la pluie.', choiceIllustrations:['umbrella','sunglasses','fan']),
      ActivityQuestion(prompt:'Quel dessin montre un nuage ?', illustration:'weather-cloud', choices:['Le nuage','La voiture','La maison'], correctIndex:0, choiceIllustrations:['weather-cloud','vehicle-car','house'], explanation:'Le nuage flotte dans le ciel.'),
    ]),
    LearningActivity(id:'places-01', title:'Les lieux de mon quartier', subtitle:'Découvrir les lieux utiles', domain:'Vie quotidienne', emoji:'🏫', colorValue:0xFFE5F4E7, questions:[
      ActivityQuestion(prompt:'Où va-t-on pour apprendre avec un enseignant ?', illustration:'school', choices:['À l’école','Au marché','À la plage'], correctIndex:0, choiceIllustrations:['school','market','house'], explanation:'À l’école, on apprend, on joue et on découvre de nouvelles choses.'),
      ActivityQuestion(prompt:'Où achète-t-on des fruits et des légumes ?', illustration:'market', choices:['Au marché','À l’école','À la maison'], correctIndex:0, choiceIllustrations:['market','school','house'], explanation:'Au marché, on peut acheter des fruits et des légumes.'),
      ActivityQuestion(prompt:'Dans quel lieu habite-t-on avec sa famille ?', illustration:'house', choices:['La maison','Le marché','L’école'], correctIndex:0, choiceIllustrations:['house','market','school'], explanation:'La maison est un lieu où l’on vit et où l’on se repose.'),
    ]),

    LearningActivity(id:'pre-reading-01', title:'Je me prépare à lire', subtitle:'Observer les images et écouter les mots', domain:'Langage et prélecture', emoji:'📖', colorValue:0xFFE1F3F1, questions:[
      ActivityQuestion(prompt:'Que regarde-t-on pour découvrir une histoire ?', illustration:'book', choices:['Un livre','Une chaussure','Une assiette'], correctIndex:0, choiceIllustrations:['book','shoe','plate'], explanation:'Dans un livre, on regarde les images et on écoute ou lit les mots.'),
      ActivityQuestion(prompt:'Quel mot commence par le même son que « maman » ?', illustration:'letter-m', choices:['Moto','Soleil','Lapin'], correctIndex:0, choiceIllustrations:['motorbike','sun','rabbit'], explanation:'Maman et moto commencent toutes les deux par le son M.'),
      ActivityQuestion(prompt:'Quand une personne lit une histoire, que fait-on ?', illustration:'book', choices:['On écoute attentivement','On crie très fort','On ferme le livre'], correctIndex:0, choiceIllustrations:['book','shout','closed-book'], explanation:'On écoute calmement et on regarde les images.'),
    ]),
    LearningActivity(id:'syllables-01', title:'Je joue avec les syllabes', subtitle:'Frapper les syllabes des mots', domain:'Langage', emoji:'👏', colorValue:0xFFFFEEDB, questions:[
      ActivityQuestion(prompt:'Écoute « ma-man ». Combien de syllabes entends-tu ?', illustration:'letter-m', choices:['1','2','3'], correctIndex:1, choiceIllustrations:['count-one','count-two','count-three'], explanation:'Ma-man : deux syllabes. Frappe doucement dans tes mains : ma, man.'),
      ActivityQuestion(prompt:'Dans « ba-na-ne », combien de syllabes ?', illustration:'banana', choices:['2','3','4'], correctIndex:1, choiceIllustrations:['count-two','count-three','count-four'], explanation:'Ba-na-ne : trois syllabes. Très bien !'),
      ActivityQuestion(prompt:'Dans « chat », combien de syllabes entends-tu ?', illustration:'cat', choices:['1','2','3'], correctIndex:0, choiceIllustrations:['count-one','count-two','count-three'], explanation:'Chat : une seule syllabe.'),
    ]),
    LearningActivity(id:'memory-01', title:'Ma mémoire en jeu', subtitle:'Observer, retenir et retrouver', domain:'Mémoire et attention', emoji:'🧠', colorValue:0xFFE8E8FF, questions:[
      ActivityQuestion(prompt:'Observe les fruits : mangue, banane, mangue. Quel fruit apparaît deux fois ?', illustration:'mango', choices:['La mangue','La banane','La pomme'], correctIndex:0, choiceIllustrations:['mango','banana','apple'], explanation:'La mangue apparaît au début et à la fin. Tu as bien observé !'),
      ActivityQuestion(prompt:'Quel animal manque dans la suite : chat, poisson, chat, … ?', illustration:'pattern', choices:['Chat','Poisson','Vache'], correctIndex:1, choiceIllustrations:['cat','fish','cow'], explanation:'Le poisson revient après le deuxième chat.'),
      ActivityQuestion(prompt:'Retiens ces formes : cercle, carré, cercle. Quelle forme revient ?', illustration:'circle', choices:['Le triangle','Le cercle','Le carré'], correctIndex:1, choiceIllustrations:['triangle','circle','square'], explanation:'Le cercle apparaît deux fois. Bravo pour ta mémoire !'),
    ]),
    LearningActivity(id:'story-garden-01', title:'La petite graine d’Awa', subtitle:'Écouter une histoire et comprendre', domain:'Histoires et compréhension', emoji:'🌱', colorValue:0xFFE5F4E7, questions:[
      ActivityQuestion(story:'Un matin, Awa trouve une petite graine. Elle la plante dans la terre et l’arrose avec un peu d’eau. Chaque jour, elle observe la terre. Quelques jours plus tard, une petite pousse verte apparaît. Awa sourit : sa plante grandit !', prompt:'Que trouve Awa au début de l’histoire ?', illustration:'story-garden', choices:['Une petite graine','Un ballon','Un poisson'], correctIndex:0, choiceIllustrations:['story-garden','toy-ball','fish'], explanation:'Awa trouve une petite graine et la plante dans la terre.'),
      ActivityQuestion(story:'Un matin, Awa trouve une petite graine. Elle la plante dans la terre et l’arrose avec un peu d’eau. Chaque jour, elle observe la terre. Quelques jours plus tard, une petite pousse verte apparaît. Awa sourit : sa plante grandit !', prompt:'Que donne Awa à la graine pour l’aider à pousser ?', illustration:'story-garden', choices:['De l’eau','Du sable sec','Un jouet'], correctIndex:0, choiceIllustrations:['water','sand','toy-ball'], explanation:'Awa arrose la graine avec un peu d’eau. Les plantes ont besoin d’eau pour grandir.'),
      ActivityQuestion(story:'Un matin, Awa trouve une petite graine. Elle la plante dans la terre et l’arrose avec un peu d’eau. Chaque jour, elle observe la terre. Quelques jours plus tard, une petite pousse verte apparaît. Awa sourit : sa plante grandit !', prompt:'Que voit Awa après quelques jours ?', illustration:'story-garden', choices:['Une pousse verte','Un avion','Une chaussure'], correctIndex:0, choiceIllustrations:['story-garden','airplane','shoe'], explanation:'Une petite pousse verte sort de la terre. Awa a pris soin de sa graine.'),
    ]),
    LearningActivity(id:'space-01', title:'Je me repère dans l’espace', subtitle:'Dessus, dessous, devant et derrière', domain:'Découverte et repérage', emoji:'🧭', colorValue:0xFFE7F2FF, questions:[
      ActivityQuestion(prompt:'Le soleil est au-dessus de la maison. Où est le soleil ?', illustration:'sun', choices:['Au-dessus','En dessous','À l’intérieur'], correctIndex:0, explanation:'Au-dessus veut dire plus haut. Le soleil est dans le ciel.', choiceIllustrations:['arrow-up','arrow-down','inside-house']),
      ActivityQuestion(prompt:'Le poisson nage dans l’eau. Où est-il ?', illustration:'fish', choices:['Dans l’eau','Sur le toit','Dans un arbre'], correctIndex:0, explanation:'Le poisson nage dans l’eau.', choiceIllustrations:['water','roof','tree']),
      ActivityQuestion(prompt:'Quand tu caches un jouet sous la table, où est-il ?', illustration:'house', choices:['Sous la table','Sur la table','Dans le ciel'], correctIndex:0, explanation:'Sous signifie en dessous. Le jouet est plus bas que la table.', choiceIllustrations:['table-under','table-over','sky']),
    ]),

    LearningActivity(id:'alphabet-03', title:'Les lettres et les voyelles', subtitle:'Reconnaître A, E, I, O, U et les premières lettres', domain:'Langage et alphabet', emoji:'🔡', colorValue:0xFFE8E8FF, questions:[
      ActivityQuestion(prompt:'Quelle lettre entend-on au début de « avion » ?', illustration:'letter-a', choices:['A','O','U'], correctIndex:0, choiceIllustrations:['letter-a','letter-c','letter-b'], explanation:'Avion commence par la lettre A. A comme avion !'),
      ActivityQuestion(prompt:'Quelle lettre commence le mot « école » ?', illustration:'letter-e', choices:['E','A','I'], correctIndex:0, choiceIllustrations:['letter-e','letter-a','letter-i'], explanation:'École commence par la lettre E. Écoute bien le son du début.'),
      ActivityQuestion(prompt:'Quelle lettre vient après B dans l’alphabet ?', illustration:'letter-b', choices:['A','C','D'], correctIndex:1, choiceIllustrations:['letter-a','letter-c','letter-d'], explanation:'Après B, on trouve C. Répétons : A, B, C !'),
    ]),
    LearningActivity(id:'story-market-01', title:'Koffi va au marché', subtitle:'Une histoire sur les achats et les nombres', domain:'Histoires et compréhension', emoji:'🧺', colorValue:0xFFFFEEDB, questions:[
      ActivityQuestion(story:'Ce matin, Koffi accompagne sa tante au marché. Ils achètent trois tomates et deux mangues. Koffi porte doucement le petit panier. Sur le chemin du retour, il remercie la vendeuse et sourit.', prompt:'Où Koffi accompagne-t-il sa tante ?', illustration:'market', choices:['Au marché','À la plage','À la gare'], correctIndex:0, choiceIllustrations:['market','weather-cloud','vehicle-bus'], explanation:'Koffi accompagne sa tante au marché pour faire des achats.'),
      ActivityQuestion(story:'Ce matin, Koffi accompagne sa tante au marché. Ils achètent trois tomates et deux mangues. Koffi porte doucement le petit panier. Sur le chemin du retour, il remercie la vendeuse et sourit.', prompt:'Combien de tomates achètent-ils ?', illustration:'carrot', choices:['Deux','Trois','Quatre'], correctIndex:1, choiceIllustrations:['count-two','count-three','count-four'], explanation:'Ils achètent trois tomates. Comptons : un, deux, trois !'),
      ActivityQuestion(story:'Ce matin, Koffi accompagne sa tante au marché. Ils achètent trois tomates et deux mangues. Koffi porte doucement le petit panier. Sur le chemin du retour, il remercie la vendeuse et sourit.', prompt:'Que fait Koffi à la vendeuse ?', illustration:'emotion-happy', choices:['Il la remercie','Il lui crie dessus','Il s’en va sans parler'], correctIndex:0, explanation:'Koffi remercie la vendeuse. Dire merci est un geste gentil.', choiceIllustrations:['smile','shout','walking-away']),
    ]),
    LearningActivity(id:'story-rain-01', title:'Amina et la pluie', subtitle:'Une histoire sur la météo et la prudence', domain:'Histoires et compréhension', emoji:'🌧️', colorValue:0xFFE7F2FF, questions:[
      ActivityQuestion(story:'Amina joue dans la cour quand de gros nuages arrivent. La pluie commence à tomber. Elle range son ballon, rejoint la maison avec un adulte et regarde les gouttes depuis la fenêtre. Après la pluie, un bel arc-en-ciel apparaît.', prompt:'Que voit Amina avant la pluie ?', illustration:'weather-cloud', choices:['De gros nuages','Des étoiles','Un feu'], correctIndex:0, choiceIllustrations:['weather-cloud','sun','shout'], explanation:'De gros nuages arrivent avant que la pluie commence.'),
      ActivityQuestion(story:'Amina joue dans la cour quand de gros nuages arrivent. La pluie commence à tomber. Elle range son ballon, rejoint la maison avec un adulte et regarde les gouttes depuis la fenêtre. Après la pluie, un bel arc-en-ciel apparaît.', prompt:'Que fait Amina quand la pluie commence ?', illustration:'weather-rain', choices:['Elle rejoint la maison avec un adulte','Elle court dans la rue seule','Elle grimpe dans un arbre'], correctIndex:0, choiceIllustrations:['house','vehicle-bike','tree'], explanation:'Amina rejoint la maison avec un adulte. C’est prudent et rassurant.'),
      ActivityQuestion(story:'Amina joue dans la cour quand de gros nuages arrivent. La pluie commence à tomber. Elle range son ballon, rejoint la maison avec un adulte et regarde les gouttes depuis la fenêtre. Après la pluie, un bel arc-en-ciel apparaît.', prompt:'Que voit-on après la pluie ?', illustration:'sun', choices:['Un arc-en-ciel','De la neige','Un nouveau ballon'], correctIndex:0, choiceIllustrations:['rainbow','weather-cloud','toy-ball'], explanation:'Après la pluie, un arc-en-ciel apparaît dans le ciel.'),
    ]),
  ];
  static LearningActivity? byId(String id) {
    for (final activity in activities) { if (activity.id == id) return activity; }
    return null;
  }
}
