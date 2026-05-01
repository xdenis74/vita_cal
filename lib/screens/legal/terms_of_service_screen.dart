import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final secondaryColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final bgColor = isDark ? AppColors.darkBackground : AppColors.lightBackground;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          l10n.tosTitle,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
            color: textColor,
          ),
        ),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).pop(),
          child: Icon(CupertinoIcons.chevron_back, color: AppColors.accent),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Termeni și Condiții de Utilizare — Calora Ai',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                color: textColor,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Ultima actualizare: 2 mai 2026',
              style: TextStyle(fontSize: 13, color: secondaryColor),
            ),
            const SizedBox(height: 24),

            _Section(
              title: '1. Cine suntem',
              body:
                  'Calora Ai (bundle ID: com.denis.vitacal) este o aplicație mobilă de urmărire nutrițională cu inteligență artificială, '
                  'dezvoltată și operată de Denis Bungheza. Prin utilizarea aplicației, accepți în întregime acești Termeni și Condiții. '
                  'Dacă nu ești de acord, te rugăm să nu utilizezi aplicația.\n\n'
                  'Contact: denis.bungheza@gmail.com',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '2. Reguli de utilizare',
              body:
                  'Prin utilizarea Calora Ai, ești de acord să nu:\n\n'
                  '• Hărțuiești, intimidezi sau abuzezi alți utilizatori prin funcțiile de mesagerie sau comentarii;\n'
                  '• Distribui conținut obscen, pornografic, violent, discriminatoriu sau ilegal;\n'
                  '• Trimiti spam, mesaje comerciale nesolicitate sau conținut publicitar neautorizat;\n'
                  '• Folosești discurs de ură bazat pe rasă, etnie, religie, sex, orientare sexuală, dizabilitate sau orice altă caracteristică protejată;\n'
                  '• Uzurpi identitatea altui utilizator sau a unui angajat Calora Ai;\n'
                  '• Accesezi sau interferezi cu contul altui utilizator;\n'
                  '• Folosești aplicația în scopuri ilegale sau în contradicție cu legislația română și europeană aplicabilă;\n'
                  '• Reverse-engineering, decompilezi sau distribui codul aplicației fără permisiune scrisă.',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '3. Conținut generat de utilizator',
              body:
                  'Ești responsabil în întregime pentru conținutul pe care îl publici (mesaje, rețete, comentarii). '
                  'Prin publicarea conținutului, acorzi Calora Ai o licență neexclusivă, gratuită și revocabilă pentru '
                  'a-l afișa în cadrul aplicației.\n\n'
                  'Calora Ai nu monitorizează preventiv conținutul, dar are dreptul să îl elimine și să suspende sau să '
                  'șteargă contul utilizatorului care încalcă acești termeni, fără notificare prealabilă în cazul '
                  'încălcărilor grave (conținut ilegal, hărțuire severă, spam masiv).',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '4. Procedura de raportare și eliminare conținut',
              body:
                  'Orice utilizator poate raporta conținut inadecvat direct din aplicație (apasă lung pe mesaj → '
                  '"Raportează mesaj", sau din meniul conversației → "Raportează utilizatorul").\n\n'
                  'Ne angajăm să analizăm fiecare raport în termen de 24 de ore de la primire. '
                  'Conținutul care încalcă clar acești termeni va fi eliminat imediat. '
                  'Cazurile complexe pot dura până la 72 de ore. Vei fi notificat prin email cu privire la rezultatul analizei.\n\n'
                  'Pentru raportări urgente (conținut ilegal, amenințări): denis.bungheza@gmail.com',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '5. Abonamente și plăți',
              body:
                  'Calora Ai oferă funcționalități gratuite și un abonament premium (Calora Ai Pro). '
                  'Abonamentul se reînnoiește automat la finalul fiecărei perioade dacă nu dezactivezi '
                  'auto-reînnoirea cu cel puțin 24 de ore înainte de data reînnoirii.\n\n'
                  'Gestionarea și anularea abonamentului se face din Setări → ID Apple → Abonamente. '
                  'Plățile sunt procesate exclusiv prin Apple App Store. Nu stocăm date de plată.',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '6. Limitarea răspunderii',
              body:
                  'Calora Ai oferă informații nutriționale cu caracter orientativ, generate prin inteligență artificială. '
                  'Acestea nu constituie sfaturi medicale și nu înlocuiesc consultul unui medic sau nutriționist autorizat.\n\n'
                  'Nu suntem răspunzători pentru decizii de sănătate luate exclusiv pe baza informațiilor din aplicație. '
                  'Aplicația este furnizată "ca atare", fără garanții de exactitate absolută a valorilor nutriționale calculate.\n\n'
                  'Răspunderea noastră totală față de tine nu poate depăși suma plătită de tine în ultimele 12 luni '
                  'pentru serviciile Calora Ai.',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '7. Proprietate intelectuală',
              body:
                  'Aplicația Calora Ai, inclusiv design-ul, codul sursă, logourile și conținutul editorial, '
                  'sunt proprietatea lui Denis Bungheza și sunt protejate de legislația privind drepturile de autor. '
                  'Este interzisă reproducerea sau distribuirea oricăror elemente fără acord scris prealabil.',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '8. Modificări ale termenilor',
              body:
                  'Ne rezervăm dreptul de a modifica acești Termeni oricând. La modificări semnificative, '
                  'te vom notifica prin aplicație sau email cu cel puțin 30 de zile înainte de intrarea în vigoare. '
                  'Continuarea utilizării aplicației după data modificărilor constituie acceptul implicit al noilor Termeni.',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '9. Legislație aplicabilă',
              body:
                  'Acești Termeni sunt guvernați de legislația română și europeană. Orice litigiu va fi soluționat '
                  'pe cale amiabilă în primă instanță. În cazul eșecului negocierii, competența aparține instanțelor '
                  'române competente.',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            _Section(
              title: '10. Contact',
              body:
                  'Denis Bungheza\n'
                  'Email: denis.bungheza@gmail.com\n'
                  'Aplicație: Calora Ai (com.denis.vitacal)',
              textColor: textColor,
              secondaryColor: secondaryColor,
            ),

            const SizedBox(height: 16),
            Text(
              '© 2026 Denis Bungheza. Toate drepturile rezervate.',
              style: TextStyle(
                fontSize: 12,
                color: secondaryColor.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String body;
  final Color textColor;
  final Color secondaryColor;

  const _Section({
    required this.title,
    required this.body,
    required this.textColor,
    required this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontSize: 14,
              color: secondaryColor,
              height: 1.55,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }
}
