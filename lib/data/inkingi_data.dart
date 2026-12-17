class EnvReport {
  final String refId;
  final String type; // INONDATION, DECHETS, DEFORESTATION, GLISSEMENT, FEU, AUTRE
  final String titleFr;
  final String titleRn;
  final String location;
  final String urgencyFr;
  final String urgencyRn;
  final String statusFr;
  final String statusRn;
  final String description;
  final String date;

  const EnvReport({
    required this.refId,
    required this.type,
    required this.titleFr,
    required this.titleRn,
    required this.location,
    required this.urgencyFr,
    required this.urgencyRn,
    required this.statusFr,
    required this.statusRn,
    required this.description,
    required this.date,
  });
}

class ClimateAlert {
  final String titleFr;
  final String titleRn;
  final String zone;
  final String messageFr;
  final String messageRn;
  final String source;
  final String date;

  const ClimateAlert({
    required this.titleFr,
    required this.titleRn,
    required this.zone,
    required this.messageFr,
    required this.messageRn,
    required this.source,
    required this.date,
  });
}

class EcoCampaign {
  final String id;
  final String titleFr;
  final String titleRn;
  final String categoryFr;
  final String categoryRn;
  final String location;
  final String date;
  final String org;
  final int volunteersNeeded;
  final int treesTarget;

  const EcoCampaign({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.categoryFr,
    required this.categoryRn,
    required this.location,
    required this.date,
    required this.org,
    required this.volunteersNeeded,
    required this.treesTarget,
  });
}

class ClimateModule {
  final int number;
  final String titleFr;
  final String titleRn;
  final String summaryFr;
  final String summaryRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const ClimateModule({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.summaryFr,
    required this.summaryRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

const List<EnvReport> initialEnvReports = [
  EnvReport(
    refId: 'INK-2026-001',
    type: 'INONDATION',
    titleFr: 'Montée des eaux près d’une route',
    titleRn: 'Amazi ariko araduga hafi y’ibarabara',
    location: 'Gatumba',
    urgencyFr: 'Élevée',
    urgencyRn: 'Ikomeye',
    statusFr: 'En cours de vérification',
    statusRn: 'Biriko birasuzumwa',
    description: 'Accumulation d’eau après les fortes pluies nocturnes.',
    date: '16 déc. 2026',
  ),
  EnvReport(
    refId: 'INK-2026-002',
    type: 'DECHETS',
    titleFr: 'Dépôt de bouteilles plastiques dans un caniveau',
    titleRn: 'Ibikoresho vya pulasitike mu muferege',
    location: 'Bujumbura Mairie',
    urgencyFr: 'Moyenne',
    urgencyRn: 'Isanzwe',
    statusFr: 'Nouveau signalement',
    statusRn: 'Gishasha',
    description: 'Caniveau partiellement bouché par des déchets plastiques.',
    date: '15 déc. 2026',
  ),
  EnvReport(
    refId: 'INK-2026-003',
    type: 'GLISSEMENT',
    titleFr: 'Fissures observées sur une pente',
    titleRn: 'Imigaga yabonetse ku musozi',
    location: 'Bujumbura Rural',
    urgencyFr: 'Élevée',
    urgencyRn: 'Ikomeye',
    statusFr: 'Transmis aux équipes techniques',
    statusRn: 'Vyarungitswe ku bahinga',
    description: 'Signes de mouvement de sol après la pluie. Rester à distance.',
    date: '14 déc. 2026',
  ),
];

const List<ClimateAlert> climateAlertsList = [
  ClimateAlert(
    titleFr: 'Vigilance fortes pluies',
    titleRn: 'Igihe c’imvura nyinshi',
    zone: 'Plaine de la Rusizi & Bujumbura',
    messageFr: 'Des précipitations importantes sont annoncées. Évitez les passages inondés et suivez les consignes des autorités.',
    messageRn: 'Hitezwe imvura nyinshi. Irinda gutambuka mu mazi kandi wumvire inzego.',
    source: 'Source météo officielle / Protection civile',
    date: '17 déc. 2026',
  ),
  ClimateAlert(
    titleFr: 'Prévention des feux de brousse',
    titleRn: 'Gukinga imiriro y’amashamba',
    zone: 'Zones rurales et collines',
    messageFr: 'Ne brûlez pas la végétation par vent fort. Signalez tout départ de feu depuis un endroit sûr.',
    messageRn: 'Ntukaturire ibimera igihe hari umuyaga mwinshi. Menyesha umuriro uri kure y’akaga.',
    source: 'Coordination environnementale',
    date: '15 déc. 2026',
  ),
];

const List<EcoCampaign> ecoCampaignsList = [
  EcoCampaign(
    id: 'C1',
    titleFr: 'Reboisement de la colline pilote',
    titleRn: 'Gutera ibiti ku musozi',
    categoryFr: 'Forêts & Reboisement',
    categoryRn: 'Amashamba',
    location: 'Bujumbura Rural',
    date: 'Samedi 20 déc. 2026',
    org: 'Association Environnementale Partenaire',
    volunteersNeeded: 30,
    treesTarget: 500,
  ),
  EcoCampaign(
    id: 'C2',
    titleFr: 'Journée Zéro Déchet Plastique — Lac Tanganyika',
    titleRn: 'Umunsi w’isuku rya pulasitike — Ikiyaga Tanganyika',
    categoryFr: 'Zéro Déchet',
    categoryRn: 'Isuku',
    location: 'Bujumbura — Berges du lac',
    date: 'Samedi 27 déc. 2026',
    org: 'Collectif Jeunes pour le Climat',
    volunteersNeeded: 50,
    treesTarget: 0,
  ),
];

const List<ClimateModule> climateModulesList = [
  ClimateModule(
    number: 1,
    titleFr: 'Prévenir les inondations',
    titleRn: 'Gukinga imyuzure',
    summaryFr: 'Réflexes de sécurité avant, pendant et après les fortes pluies.',
    summaryRn: 'Ico wokora imbere, mu gihe n’inyuma y’imvura nyinshi.',
    pointsFr: [
      'Ne traversez jamais une route ou un pont submergé par l’eau.',
      'Gardez les caniveaux propres pour permettre l’écoulement.',
      'En cas de danger immédiat, rejoignez un lieu sûr sans attendre.',
    ],
    pointsRn: [
      'Ntukigere utambuka mu mazi ari mu ibarabara canke ku kiraro.',
      'Bungabunga isuku ry’imiferege kugira amazi atembe neza.',
      'Mu kaga kihuta, ja ahantu hatekaniwe ubwo nyene.',
    ],
  ),
  ClimateModule(
    number: 2,
    titleFr: 'Glissements de terrain & érosion',
    titleRn: 'Inkurikizi z’inkorera n’imisozi',
    summaryFr: 'Reconnaître les signes précurseurs et protéger les sols.',
    summaryRn: 'Kumenya ibimenyetso vy’inkorera no gukingira ubutaka.',
    pointsFr: [
      'Ne vous approchez pas d’une pente fissurée ou instable.',
      'Les haies antiérosives et la végétation aident à protéger les sols.',
      'Signalez immédiatement tout mouvement de terrain aux équipes compétentes.',
    ],
    pointsRn: [
      'Ntukegere umusozi urimwo imigaga.',
      'Gutera ibimera n’imivyaro bifasha gukingira ubutaka.',
      'Menyesha vuba ibimenyetso vy’ukwegera kw’isi.',
    ],
  ),
  ClimateModule(
    number: 3,
    titleFr: 'Stop aux déchets plastiques',
    titleRn: 'Kurwanya ibikoresho vya pulasitike',
    summaryFr: 'Trier, réduire et protéger nos rivières et le lac Tanganyika.',
    summaryRn: 'Gutoranya imyanda no gukingira inzuzi n’ikiyaga Tanganyika.',
    pointsFr: [
      'Évitez de jeter les bouteilles et sacs plastiques dans les caniveaux.',
      'Séparez les déchets recyclables des déchets organiques.',
      'Les plastiques dans l’eau menacent la biodiversité et bloquent les drains.',
    ],
    pointsRn: [
      'Irinda guta amacupa ya pulasitike mu miferege.',
      'Tandukanya imyanda ishobora gusubira gukoreshwa.',
      'Pulasitike mu mazi zirabangamira ikiyaga n’ibimera.',
    ],
  ),
  ClimateModule(
    number: 4,
    titleFr: 'Stop aux feux de brousse',
    titleRn: 'Gukinga imiriro y’amashamba',
    summaryFr: 'Comportements sûrs et signalement à distance.',
    summaryRn: 'Kubungabunga amashamba no kumenyesha umuriro uri kure.',
    pointsFr: [
      'Ne combattez jamais seul un incendie dangereux.',
      'Signalez la fumée ou le feu depuis un endroit sûr.',
      'Protéger la végétation préserve l’eau, l’air et les sols.',
    ],
    pointsRn: [
      'Ntukigere urwanya umuriro w’ishamba wenyene.',
      'Menyesha umwotsi canke umuriro uri ahantu hatekaniwe.',
      'Gukingira ibimera bikiza amazi n’ubutaka.',
    ],
  ),
];
