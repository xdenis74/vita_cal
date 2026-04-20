import 'dart:math';

class Proverb {
  final String latin;
  final String translation;
  final String author;
  final String key;

  const Proverb({
    required this.latin,
    required this.translation,
    required this.author,
    required this.key,
  });
}

class Proverbs {
  Proverbs._();

  static const List<Proverb> all = [
    // ── Clasice latine (cele mai celebre) ──
    Proverb(
      key: 'mens_sana',
      latin: '„Mens sana in corpore sano"',
      translation: 'O minte sănătoasă într-un corp sănătos',
      author: 'Juvenal',
    ),
    Proverb(
      key: 'carpe_diem',
      latin: '„Carpe diem, quam minimum credula postero"',
      translation: 'Trăiește ziua de azi, nu amâna pe mâine',
      author: 'Horațiu',
    ),
    Proverb(
      key: 'per_aspera',
      latin: '„Per aspera ad astra"',
      translation: 'Prin greutăți ajungi la stele',
      author: 'Seneca',
    ),
    Proverb(
      key: 'veni_vidi_vici',
      latin: '„Veni, vidi, vici"',
      translation: 'Am venit, am văzut, am învins',
      author: 'Iulius Caesar',
    ),
    Proverb(
      key: 'cibus_est_medicina',
      latin: '„Fa din mâncare medicamentul tău"',
      translation: 'Și nu vei avea nevoie de medicamente',
      author: 'Hipocrate',
    ),

    // ── Stoicism & filozofie ──
    Proverb(
      key: 'obstacles',
      latin: '„Obstacolul din cale devine calea"',
      translation: 'Impedimentul acțiunii avansează acțiunea',
      author: 'Marcus Aurelius',
    ),
    Proverb(
      key: 'suffer_discipline',
      latin: '„Alege-ți suferința: disciplina sau regretul"',
      translation: 'Disciplina cântărește grame, regretul cântărește tone',
      author: 'Jim Rohn',
    ),
    Proverb(
      key: 'socrates_shame',
      latin: '„Ce rușine să îmbătrânești"',
      translation: 'Fără să vezi ce poate deveni corpul tău',
      author: 'Socrate',
    ),
    Proverb(
      key: 'seneca_body',
      latin: '„Nu e scurt timpul pe care îl avem"',
      translation: 'Ci mult cel pe care îl irosim',
      author: 'Seneca',
    ),
    Proverb(
      key: 'aristotle_habit',
      latin: '„Noi suntem ceea ce facem în mod repetat"',
      translation: 'Excelența nu e un act, ci un obicei',
      author: 'Aristotel',
    ),

    // ── Fitness & performanță ──
    Proverb(
      key: 'ali_impossible',
      latin: '„Imposibilul e doar o părere"',
      translation: 'E o provocare care te face să crești',
      author: 'Muhammad Ali',
    ),
    Proverb(
      key: 'schwarzenegger',
      latin: '„Ultima repetare, unde crești"',
      translation: 'Cele mai grele repetări sunt cele care contează',
      author: 'Arnold Schwarzenegger',
    ),
    Proverb(
      key: 'jordan_fail',
      latin: '„Am ratat de peste 9.000 de ori în carieră"',
      translation: 'De aceea am reușit',
      author: 'Michael Jordan',
    ),
    Proverb(
      key: 'nike',
      latin: '„Corpul tău poate aproape orice"',
      translation: 'Pe mintea ta trebuie s-o convingi',
      author: 'Proverb sportiv',
    ),
    Proverb(
      key: 'bruce_lee',
      latin: '„Nu mă tem de cel care a exersat 10.000 de lovituri"',
      translation: 'Mă tem de cel care a exersat o lovitură de 10.000 de ori',
      author: 'Bruce Lee',
    ),

    // ── Disciplină & consistență ──
    Proverb(
      key: 'gutta_cavat',
      latin: '„Gutta cavat lapidem"',
      translation:
          'Picătura de apă sparge piatra — nu prin forță, ci prin perseverență',
      author: 'Ovidiu',
    ),
    Proverb(
      key: 'labor_omnia_vincit',
      latin: '„Labor omnia vincit"',
      translation: 'Munca stăruitoare învinge orice obstacol',
      author: 'Vergiliu',
    ),
    Proverb(
      key: 'consistency',
      latin: '„Nu contează cât de încet mergi"',
      translation: 'Atâta timp cât nu te oprești',
      author: 'Confucius',
    ),
    Proverb(
      key: 'mandela',
      latin: '„Totul pare imposibil"',
      translation: 'Până când e făcut',
      author: 'Nelson Mandela',
    ),
    Proverb(
      key: 'churchill',
      latin: '„Succesul nu e final, eșecul nu e fatal"',
      translation: 'Contează doar curajul de a continua',
      author: 'Winston Churchill',
    ),

    // ── Nutriție & sănătate ──
    Proverb(
      key: 'da_vinci',
      latin: '„Simplitatea e forma supremă a sofisticării"',
      translation: 'Mănâncă simplu, trăiește bine',
      author: 'Leonardo da Vinci',
    ),
    Proverb(
      key: 'gandhi_health',
      latin: '„Sănătatea e adevărata bogăție"',
      translation: 'Nu bucățile de aur și argint',
      author: 'Mahatma Gandhi',
    ),
    Proverb(
      key: 'water_life',
      latin: '„Apa e forța motrice a întregii naturi"',
      translation: 'Fiecare pahar te aduce mai aproape de echilibru',
      author: 'Leonardo da Vinci',
    ),
    Proverb(
      key: 'sleep_power',
      latin: '„Somnul e cel mai bun medicament"',
      translation: 'Un corp odihnit e un corp puternic',
      author: 'Dalai Lama',
    ),
    Proverb(
      key: 'beginning',
      latin: '„Începutul e jumătate din tot"',
      translation: 'Cel mai greu pas e primul — l-ai făcut deja',
      author: 'Platon',
    ),
  ];

  static final _random = Random();

  static Proverb get random => all[_random.nextInt(all.length)];

  static Proverb getByKey(String key) {
    return all.firstWhere((p) => p.key == key, orElse: () => random);
  }

  static Proverb get dailyProverb {
    final dayOfYear = DateTime.now()
        .difference(DateTime(DateTime.now().year))
        .inDays;
    return all[dayOfYear % all.length];
  }
}
