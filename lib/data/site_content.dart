import '../models/content.dart';

/// Statiskt innehåll som på webbplatsen lagras i databasen och seedas via
/// scripts/seed.ts. Här levereras det direkt i appen så att den fungerar offline.
abstract final class SiteContent {
  static const contactEmail = 'kansli@halmstadmoske.se';
  static const footerEmail = 'post@halmstadsmoske.se';
  static const address = 'Fredsgatan 15, 302 64 Halmstad';
  static const orgNumber = '849202-3992';
  static const website = 'https://halmstadmoske.se';

  static final List<Announcement> announcements = () {
    final now = DateTime.now();
    const day = Duration(days: 1);
    return [
      Announcement(
        id: 'official-mobile-app',
        titleSv: 'Viktig information: Halmstads Moskés officiella mobilapp',
        titleEn: 'Important notice: Halmstad Mosque’s official mobile app',
        bodySv:
            'Från och med idag är detta Halmstads Moskés officiella mobilapp. Här hittar du bönetider, nyheter och information om moskéns verksamhet.',
        bodyEn:
            'From today onward, this is the official mobile app for Halmstad Mosque. Find prayer times, news and information about the mosque’s activities here.',
        category: 'VIKTIGT',
        pinned: true,
        startsAt: now,
      ),
      Announcement(
        id: 'ramadan-opening-hours',
        titleSv: 'Nya öppettider inför Ramadan',
        titleEn: 'New opening hours ahead of Ramadan',
        bodySv:
            'Från och med nästa vecka håller moskén öppet från 30 minuter före Fajr till 30 minuter efter Isha. Vi förbereder gemensamma iftar-kvällar och välkomnar frivilliga.\n\nAnmäl ditt intresse via kontaktformuläret.',
        bodyEn:
            'From next week the mosque is open from 30 minutes before Fajr until 30 minutes after Isha. We are preparing communal iftar evenings and welcome volunteers.\n\nRegister your interest through the contact form.',
        category: 'NYHET',
        pinned: true,
        startsAt: now.subtract(day * 2),
        endsAt: now.add(day * 30),
      ),
      Announcement(
        id: 'open-house-schools',
        titleSv: 'Öppet hus för skolklasser',
        titleEn: 'Open house for school classes',
        bodySv:
            'Under hösten tar vi emot skolklasser för guidade besök. Eleverna får lära sig om moskéns roll i Halmstad och ställa frågor i en trygg miljö.\n\nBoka via kontaktformuläret med ämnet ”Skolbesök”.',
        bodyEn:
            'During the autumn we welcome school classes for guided visits. Pupils learn about the mosque role in Halmstad and ask questions in a safe environment.\n\nBook via the contact form with the topic “School visit”.',
        category: 'EVENEMANG',
        pinned: false,
        startsAt: now.add(day * 5),
        endsAt: now.add(day * 60),
      ),
      Announcement(
        id: 'fundraiser-teaching-room',
        titleSv: 'Insamling: nytt undervisningsrum',
        titleEn: 'Fundraiser: new teaching room',
        bodySv:
            'Vi samlar in medel för att inreda ett nytt undervisningsrum för koranskolan. Varje gåva, stor som liten, bidrar till barnens lärande.\n\nStöd oss via Swish eller Bankgiro.',
        bodyEn:
            'We are raising funds to furnish a new teaching room for the Quran school. Every gift, large or small, supports the children learning.\n\nSupport us via Swish or Bankgiro.',
        category: 'INSAMLING',
        pinned: false,
        startsAt: now.subtract(day * 7),
        endsAt: now.add(day * 90),
      ),
    ];
  }();

  static const services = <ServiceProgram>[
    ServiceProgram(
      slug: 'fredagsbon',
      titleSv: "Fredagsbön (Jumu'ah)",
      titleEn: "Friday prayer (Jumu'ah)",
      descriptionSv:
          'Gemensam fredagsbön med predikan på svenska och arabiska. Alla är välkomna – kom gärna 15 minuter i förväg.',
      descriptionEn:
          'Congregational Friday prayer with a sermon in Swedish and Arabic. Everyone is welcome – please arrive 15 minutes early.',
      scheduleSv: 'Fredagar, khutbah 12:00',
      scheduleEn: 'Fridays, khutbah 12:00',
      icon: 'mosque',
    ),
    ServiceProgram(
      slug: 'koranskola',
      titleSv: 'Koranskola för barn & unga',
      titleEn: 'Quran school for children & youth',
      descriptionSv:
          'Lördagsskola där barn och unga lär sig läsa, recitera och förstå Koranen i en trygg miljö. Undervisning i mindre grupper med behöriga lärare.',
      descriptionEn:
          'Saturday school where children and youth learn to read, recite and understand the Quran in a safe environment. Small-group teaching with qualified teachers.',
      scheduleSv: 'Lördagar 10:00–13:00',
      scheduleEn: 'Saturdays 10:00–13:00',
      icon: 'school',
      contactInfo: 'koranskola@halmstadmoske.se',
    ),
    ServiceProgram(
      slug: 'studiebesok',
      titleSv: 'Studiebesök & öppna hus',
      titleEn: 'School visits & open house',
      descriptionSv:
          'Skolklasser, föreningar och allmänhet är välkomna att besöka moskén. Vi berättar om islam, moskéns verksamhet och svarar på frågor.',
      descriptionEn:
          'School classes, associations and the public are welcome to visit the mosque. We talk about Islam, the mosque work and answer questions.',
      scheduleSv: 'Vardagar efter överenskommelse',
      scheduleEn: 'Weekdays by arrangement',
      icon: 'groups',
      contactInfo: 'besok@halmstadmoske.se',
    ),
    ServiceProgram(
      slug: 'vigsler',
      titleSv: 'Vigsel & familjerådgivning',
      titleEn: 'Marriage & family counselling',
      descriptionSv:
          'Islamisk vigsel och rådgivning för par och familjer. Kontakta kansliet för tider, dokument och praktiska frågor.',
      descriptionEn:
          'Islamic marriage ceremony and counselling for couples and families. Contact the office for times, documents and practical questions.',
      scheduleSv: 'Bokas via kansliet',
      scheduleEn: 'Book via the office',
      icon: 'favorite',
      contactInfo: 'kansli@halmstadmoske.se',
    ),
    ServiceProgram(
      slug: 'ungdomsverksamhet',
      titleSv: 'Ungdomsverksamhet',
      titleEn: 'Youth activities',
      descriptionSv:
          'Träffar, samtal och aktiviteter för unga. Ett forum för vänskap, kunskap och samhällsengagemang.',
      descriptionEn:
          'Meetups, conversations and activities for young people. A forum for friendship, knowledge and civic engagement.',
      scheduleSv: 'Fredagar 18:30–20:30',
      scheduleEn: 'Fridays 18:30–20:30',
      icon: 'diversity',
      contactInfo: 'ungdom@halmstadmoske.se',
    ),
    ServiceProgram(
      slug: 'begravning',
      titleSv: 'Begravningshjälp',
      titleEn: 'Funeral support',
      descriptionSv:
          'Stöd och vägledning vid begravning enligt islamisk sed, i samarbete med myndigheter och begravningsentreprenörer.',
      descriptionEn:
          'Support and guidance for funerals according to Islamic custom, in cooperation with authorities and funeral directors.',
      scheduleSv: 'Dygnet runt via kansliet',
      scheduleEn: 'Around the clock via the office',
      icon: 'volunteer',
      contactInfo: 'kansli@halmstadmoske.se',
    ),
  ];

  static const donation = DonationInfo(
    swishNumber: '123 065 8617',
    bankgiro: '5624-1706',
    recipientName: 'Halmstads Islamiska Församling',
    descriptionSv:
        'Varje bidrag går oavkortat till moskéns dagliga drift, undervisning och gemenskap.',
    descriptionEn:
        "Every contribution goes directly to the mosque's daily operations, education and community.",
    bankgiroNoteSv: 'Märk betalningen med ”Gåva” eller ”Sadaqah”.',
    bankgiroNoteEn: 'Mark the payment with “Gift” or “Sadaqah”.',
  );

  static const campaigns = <DonationCampaign>[
    DonationCampaign(
      id: 'teaching-room',
      titleSv: 'Nytt undervisningsrum',
      titleEn: 'New teaching room',
      descriptionSv:
          'Hjälp oss inreda ett ljust och tryggt rum för koranskolan med böcker, mattor och möbler.',
      descriptionEn:
          'Help us furnish a bright and safe room for the Quran school with books, carpets and furniture.',
      goalAmount: 150000,
      currentAmount: 62500,
    ),
    DonationCampaign(
      id: 'maintenance',
      titleSv: 'Underhåll av moskén',
      titleEn: 'Mosque maintenance',
      descriptionSv:
          'Bidra till löpande underhåll av lokalerna – el, värme och reparationer.',
      descriptionEn:
          'Contribute to the ongoing maintenance of the premises – electricity, heating and repairs.',
      goalAmount: 80000,
      currentAmount: 31000,
    ),
  ];

  static const inspiration = <InspirationItem>[
    InspirationItem(
      id: 'quran-23-118',
      kind: InspirationKind.ayah,
      arabic: 'وَقُل رَّبِّ اغْفِرْ وَارْحَمْ وَأَنتَ خَيْرُ الرَّاحِمِينَ',
      sv: 'Och säg: ”Herre, förlåt och förbarma Dig; Du är den barmhärtigaste av alla.”',
      en: 'And say: “My Lord, forgive and have mercy, and You are the best of the merciful.”',
      referenceSv: 'Koranen 23:118',
      referenceEn: 'Quran 23:118',
    ),
    InspirationItem(
      id: 'quran-2-201',
      kind: InspirationKind.ayah,
      arabic:
          'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
      sv: 'Herre, ge oss det goda i denna värld och det goda i det kommande livet, och skydda oss från Eldens straff.',
      en: 'Our Lord, give us good in this world and good in the Hereafter, and protect us from the punishment of the Fire.',
      referenceSv: 'Koranen 2:201',
      referenceEn: 'Quran 2:201',
    ),
    InspirationItem(
      id: 'quran-3-173',
      kind: InspirationKind.ayah,
      arabic: 'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ',
      sv: 'Gud är oss nog, och Han är den bäste beskyddaren.',
      en: 'Sufficient for us is Allah, and He is the best Disposer of affairs.',
      referenceSv: 'Koranen 3:173',
      referenceEn: 'Quran 3:173',
    ),
    InspirationItem(
      id: 'quran-13-28',
      kind: InspirationKind.ayah,
      arabic: 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
      sv: 'Sannerligen, genom att minnas Gud finner hjärtana ro.',
      en: 'Verily, in the remembrance of Allah do hearts find rest.',
      referenceSv: 'Koranen 13:28',
      referenceEn: 'Quran 13:28',
    ),
    InspirationItem(
      id: 'quran-17-24',
      kind: InspirationKind.ayah,
      arabic: 'رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
      sv: 'Herre, förbarma Dig över dem, så som de tog hand om mig när jag var liten.',
      en: 'My Lord, have mercy upon them as they brought me up when I was small.',
      referenceSv: 'Koranen 17:24',
      referenceEn: 'Quran 17:24',
    ),
    InspirationItem(
      id: 'quran-20-114',
      kind: InspirationKind.ayah,
      arabic: 'رَّبِّ زِدْنِي عِلْمًا',
      sv: 'Herre, föröka min kunskap.',
      en: 'My Lord, increase me in knowledge.',
      referenceSv: 'Koranen 20:114',
      referenceEn: 'Quran 20:114',
    ),
    InspirationItem(
      id: 'quran-21-87',
      kind: InspirationKind.ayah,
      arabic:
          'لَّا إِلَٰهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ',
      sv: 'Det finns ingen gud utom Du! Lovad vare Du! Jag har sannerligen gjort orätt.',
      en: 'There is no deity except You; exalted are You. Indeed, I have been of the wrongdoers.',
      referenceSv: 'Koranen 21:87',
      referenceEn: 'Quran 21:87',
    ),
    InspirationItem(
      id: 'quran-40-60',
      kind: InspirationKind.ayah,
      arabic: 'ادْعُونِي أَسْتَجِبْ لَكُمْ',
      sv: 'Åkalla Mig, så skall Jag svara er.',
      en: 'Call upon Me; I will respond to you.',
      referenceSv: 'Koranen 40:60',
      referenceEn: 'Quran 40:60',
    ),
    InspirationItem(
      id: 'quran-94-5-6',
      kind: InspirationKind.ayah,
      arabic: 'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا ۞ إِنَّ مَعَ الْعُسْرِ يُسْرًا',
      sv: 'Sannerligen, med svårigheten kommer lättnad – ja, med svårigheten kommer lättnad.',
      en: 'For indeed, with hardship comes ease. Indeed, with hardship comes ease.',
      referenceSv: 'Koranen 94:5–6',
      referenceEn: 'Quran 94:5–6',
    ),
    InspirationItem(
      id: 'darood-ibrahimiyyah',
      kind: InspirationKind.darood,
      arabic:
          'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ إِنَّكَ حَمِيدٌ مَجِيدٌ',
      sv: 'O Allah, sänd Din välsignelse över Muhammad och Muhammads familj, så som Du välsignade Ibrahim och Ibrahims familj. Du är lovprisad och ärad.',
      en: 'O Allah, send Your blessings upon Muhammad and the family of Muhammad, as You blessed Ibrahim and the family of Ibrahim. Indeed, You are Praiseworthy, Most Glorious.',
      referenceSv: 'Salawat Ibrahimiyyah • Sahih al-Bukhari 3370',
      referenceEn: 'Salawat Ibrahimiyyah • Sahih al-Bukhari 3370',
    ),
    InspirationItem(
      id: 'dua-allahumma-innaka-afuwwun',
      kind: InspirationKind.dua,
      arabic: 'اللَّهُمَّ إِنَّكَ عَفُوٌّ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي',
      sv: 'O Allah, Du är förlåtande och Du älskar förlåtelse – förlåt mig.',
      en: 'O Allah, You are Most Forgiving, and You love forgiveness; so forgive me.',
      referenceSv: 'Sunan at-Tirmidhi 3513',
      referenceEn: 'Sunan at-Tirmidhi 3513',
    ),
    InspirationItem(
      id: 'dua-allahumma-ainni',
      kind: InspirationKind.dua,
      arabic:
          'اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ وَشُكْرِكَ وَحُسْنِ عِبَادَتِكَ',
      sv: 'O Allah, hjälp mig att minnas Dig, att tacka Dig och att dyrka Dig på bästa sätt.',
      en: 'O Allah, help me to remember You, to thank You, and to worship You in the best manner.',
      referenceSv: 'Sunan Abi Dawud 1522',
      referenceEn: 'Sunan Abi Dawud 1522',
    ),
  ];

  static List<Announcement> activeAnnouncements([DateTime? now]) {
    final moment = now ?? DateTime.now();
    return announcements
        .where((item) =>
            item.published &&
            (item.startsAt == null || !item.startsAt!.isAfter(moment)) &&
            (item.endsAt == null || item.endsAt!.isAfter(moment)))
        .toList(growable: false)
      ..sort((a, b) {
        if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
        final aStart = a.startsAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bStart = b.startsAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bStart.compareTo(aStart);
      });
  }
}
