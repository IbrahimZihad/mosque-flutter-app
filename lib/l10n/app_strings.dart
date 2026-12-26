class PrivacySectionStrings {
  const PrivacySectionStrings({
    required this.title,
    required this.paragraphs,
    this.bullets = const [],
  });

  final String title;
  final List<String> paragraphs;
  final List<String> bullets;
}

class MetaStrings {
  const MetaStrings({required this.localeName, required this.otherLocaleName});

  final String localeName;
  final String otherLocaleName;
}

class NavStrings {
  const NavStrings({
    required this.home,
    required this.prayer,
    required this.quran,
    required this.services,
    required this.support,
    required this.contact,
    required this.news,
    required this.privacy,
    required this.more,
    required this.menu,
    required this.language,
    required this.mainNav,
  });

  final String home;
  final String prayer;
  final String quran;
  final String services;
  final String support;
  final String contact;
  final String news;
  final String privacy;
  final String more;
  final String menu;
  final String language;
  final String mainNav;
}

class CommonStrings {
  const CommonStrings({
    required this.donate,
    required this.copy,
    required this.copied,
    required this.readMore,
    required this.seeAll,
    required this.back,
    required this.loading,
    required this.today,
    required this.live,
    required this.everyFriday,
    required this.close,
    required this.swish,
    required this.bankgiro,
    required this.email,
    required this.phone,
    required this.address,
  });

  final String donate;
  final String copy;
  final String copied;
  final String readMore;
  final String seeAll;
  final String back;
  final String loading;
  final String today;
  final String live;
  final String everyFriday;
  final String close;
  final String swish;
  final String bankgiro;
  final String email;
  final String phone;
  final String address;
}

class FooterStrings {
  const FooterStrings({
    required this.copyright,
    required this.address,
    required this.privacy,
    required this.builtNote,
    required this.congregation,
    required this.explore,
    required this.contact,
    required this.support,
    required this.orgNumber,
    required this.scheduleNote,
    required this.developedBy,
  });

  final String copyright;
  final String address;
  final String privacy;
  final String builtNote;
  final String congregation;
  final String explore;
  final String contact;
  final String support;
  final String orgNumber;
  final String scheduleNote;
  final String developedBy;
}

class HomeStrings {
  const HomeStrings({
    required this.heroTitle,
    required this.live,
    required this.nextPrayer,
    required this.countdownEyebrow,
    required this.nextPrayerIn,
    required this.nextPrayerNow,
    required this.sunrise,
    required this.sunriseNote,
    required this.iqamahAt,
    required this.remaining,
    required this.shuruq,
    required this.fridayPrayer,
    required this.khutbahAt,
    required this.quranEyebrow,
    required this.quranCredit,
    required this.supportEyebrow,
    required this.supportText,
    required this.liveUpdating,
    required this.inspirationLabel,
    required this.ayahLabel,
    required this.duaLabel,
    required this.daroodLabel,
    required this.pauseSlideshow,
    required this.playSlideshow,
    required this.showSlide,
    required this.newsTitle,
    required this.newsSubtitle,
    required this.showAllPrograms,
    required this.allNews,
    required this.servicesEyebrow,
    required this.readAnnouncement,
    required this.pinned,
    required this.remainingSuffix,
  });

  final String heroTitle;
  final String live;
  final String nextPrayer;
  final String countdownEyebrow;
  final String nextPrayerIn;
  final String nextPrayerNow;
  final String sunrise;
  final String sunriseNote;
  final String iqamahAt;
  final String remaining;
  final String shuruq;
  final String fridayPrayer;
  final String khutbahAt;
  final String quranEyebrow;
  final String quranCredit;
  final String supportEyebrow;
  final String supportText;
  final String liveUpdating;
  final String inspirationLabel;
  final String ayahLabel;
  final String duaLabel;
  final String daroodLabel;
  final String pauseSlideshow;
  final String playSlideshow;
  final String showSlide;
  final String newsTitle;
  final String newsSubtitle;
  final String showAllPrograms;
  final String allNews;
  final String servicesEyebrow;
  final String readAnnouncement;
  final String pinned;
  final String remainingSuffix;
}

class PrayerStrings {
  const PrayerStrings({
    required this.title,
    required this.eyebrow,
    required this.nextIs,
    required this.nextIsNoIqamah,
    required this.timeLeft,
    required this.reminder,
    required this.reminderNote,
    required this.reminderOn,
    required this.reminderOff,
    required this.reminderBanner,
    required this.today,
    required this.thisWeek,
    required this.monthTable,
    required this.prayerCol,
    required this.adhanCol,
    required this.iqamahCol,
    required this.statusCol,
    required this.nextPrayerStatus,
    required this.passedStatus,
    required this.notCongregation,
    required this.offsetMinutes,
    required this.fridayTitle,
    required this.fridayEyebrow,
    required this.khutbah,
    required this.jumuahIqamah,
    required this.jumuahNote,
    required this.overrideBadge,
    required this.notes,
    required this.calendarTitle,
    required this.weekTitle,
    required this.dayTitle,
    required this.dateCol,
    required this.jumuahShort,
    required this.prevMonth,
    required this.nextMonth,
    required this.currentMonth,
    required this.downloadSchedule,
    required this.downloadCopied,
    required this.allTimesNote,
    required this.sunriseLabel,
    required this.noTimes,
    required this.todayLabel,
    required this.tomorrowLabel,
    required this.reminderEnabledSnack,
    required this.reminderDisabledSnack,
  });

  final String title;
  final String eyebrow;
  final String nextIs;
  final String nextIsNoIqamah;
  final String timeLeft;
  final String reminder;
  final String reminderNote;
  final String reminderOn;
  final String reminderOff;
  final String reminderBanner;
  final String today;
  final String thisWeek;
  final String monthTable;
  final String prayerCol;
  final String adhanCol;
  final String iqamahCol;
  final String statusCol;
  final String nextPrayerStatus;
  final String passedStatus;
  final String notCongregation;
  final String offsetMinutes;
  final String fridayTitle;
  final String fridayEyebrow;
  final String khutbah;
  final String jumuahIqamah;
  final String jumuahNote;
  final String overrideBadge;
  final String notes;
  final String calendarTitle;
  final String weekTitle;
  final String dayTitle;
  final String dateCol;
  final String jumuahShort;
  final String prevMonth;
  final String nextMonth;
  final String currentMonth;
  final String downloadSchedule;
  final String downloadCopied;
  final String allTimesNote;
  final String sunriseLabel;
  final String noTimes;
  final String todayLabel;
  final String tomorrowLabel;
  final String reminderEnabledSnack;
  final String reminderDisabledSnack;
}

class QuranStrings {
  const QuranStrings({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.credit,
    required this.translationNote,
    required this.selectedSurahs,
    required this.transliterationOn,
    required this.transliterationOff,
    required this.fontSizeDecrease,
    required this.fontSizeIncrease,
    required this.reciter,
    required this.play,
    required this.pause,
    required this.playing,
    required this.verse,
    required this.verses,
    required this.meccan,
    required this.medinan,
    required this.back,
    required this.translationSv,
    required this.translationEn,
    required this.audioUnsupported,
    required this.playingVerse,
    required this.allVerses,
    required this.listen,
    required this.translationCreditShort,
    required this.ayahOfTheDay,
    required this.loadError,
    required this.chooseSurah,
    required this.tapToListen,
    required this.audioLoading,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String credit;
  final String translationNote;
  final String selectedSurahs;
  final String transliterationOn;
  final String transliterationOff;
  final String fontSizeDecrease;
  final String fontSizeIncrease;
  final String reciter;
  final String play;
  final String pause;
  final String playing;
  final String verse;
  final String verses;
  final String meccan;
  final String medinan;
  final String back;
  final String translationSv;
  final String translationEn;
  final String audioUnsupported;
  final String playingVerse;
  final String allVerses;
  final String listen;
  final String translationCreditShort;
  final String ayahOfTheDay;
  final String loadError;
  final String chooseSurah;
  final String tapToListen;
  final String audioLoading;
}

class ServicesStrings {
  const ServicesStrings({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.contact,
    required this.register,
    required this.noServices,
    required this.schedule,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String contact;
  final String register;
  final String noServices;
  final String schedule;
}

class SupportStrings {
  const SupportStrings({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.quickGift,
    required this.donateCta,
    required this.donateInfo,
    required this.recipient,
    required this.copySwish,
    required this.copyBankgiro,
    required this.chooseAmount,
    required this.customAmount,
    required this.bankgiro,
    required this.bankgiroNote,
    required this.campaigns,
    required this.goal,
    required this.raised,
    required this.noCampaigns,
    required this.swishQr,
    required this.scan,
    required this.amountNote,
    required this.monthlySupport,
    required this.monthlySupportText,
    required this.copiedBankgiro,
    required this.copiedSwish,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String quickGift;
  final String donateCta;
  final String donateInfo;
  final String recipient;
  final String copySwish;
  final String copyBankgiro;
  final String chooseAmount;
  final String customAmount;
  final String bankgiro;
  final String bankgiroNote;
  final String campaigns;
  final String goal;
  final String raised;
  final String noCampaigns;
  final String swishQr;
  final String scan;
  final String amountNote;
  final String monthlySupport;
  final String monthlySupportText;
  final String copiedBankgiro;
  final String copiedSwish;
}

class ContactStrings {
  const ContactStrings({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.findUs,
    required this.address,
    required this.openingHours,
    required this.visitorGuide,
    required this.guide1,
    required this.guide2,
    required this.guide3,
    required this.formTitle,
    required this.name,
    required this.email,
    required this.phone,
    required this.phoneOptional,
    required this.topic,
    required this.message,
    required this.namePlaceholder,
    required this.emailPlaceholder,
    required this.phonePlaceholder,
    required this.messagePlaceholder,
    required this.send,
    required this.sending,
    required this.success,
    required this.error,
    required this.privacyNote,
    required this.consent,
    required this.addressLabel,
    required this.emailLabel,
    required this.phoneLabel,
    required this.visitUs,
    required this.mapNote,
    required this.openMap,
    required this.openEmail,
    required this.mailFallback,
    required this.mailFallbackNote,
    required this.requiredField,
    required this.invalidEmail,
    required this.consentRequired,
    required this.topics,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String findUs;
  final String address;
  final String openingHours;
  final String visitorGuide;
  final String guide1;
  final String guide2;
  final String guide3;
  final String formTitle;
  final String name;
  final String email;
  final String phone;
  final String phoneOptional;
  final String topic;
  final String message;
  final String namePlaceholder;
  final String emailPlaceholder;
  final String phonePlaceholder;
  final String messagePlaceholder;
  final String send;
  final String sending;
  final String success;
  final String error;
  final String privacyNote;
  final String consent;
  final String addressLabel;
  final String emailLabel;
  final String phoneLabel;
  final String visitUs;
  final String mapNote;
  final String openMap;
  final String openEmail;
  final String mailFallback;
  final String mailFallbackNote;
  final String requiredField;
  final String invalidEmail;
  final String consentRequired;
  final Map<String, String> topics;
}

class AnnouncementsStrings {
  const AnnouncementsStrings({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.empty,
    required this.pinned,
    required this.backHome,
    required this.validUntil,
    required this.startsAt,
    required this.categories,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String empty;
  final String pinned;
  final String backHome;
  final String validUntil;
  final String startsAt;
  final Map<String, String> categories;
}

class PrivacyStrings {
  const PrivacyStrings({
    required this.eyebrow,
    required this.title,
    required this.updated,
    required this.intro,
    required this.sections,
  });

  final String eyebrow;
  final String title;
  final String updated;
  final String intro;
  final List<PrivacySectionStrings> sections;
}

class ErrorStrings {
  const ErrorStrings({
    required this.title,
    required this.description,
    required this.backHome,
    required this.generic,
  });

  final String title;
  final String description;
  final String backHome;
  final String generic;
}

class MoreStrings {
  const MoreStrings({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.language,
    required this.languageNote,
    required this.about,
    required this.aboutText,
    required this.version,
    required this.contactCard,
    required this.contactCardText,
    required this.privacyCard,
    required this.privacyCardText,
    required this.newsCard,
    required this.newsCardText,
    required this.supportCard,
    required this.supportCardText,
    required this.reminderCard,
    required this.reminderCardText,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String language;
  final String languageNote;
  final String about;
  final String aboutText;
  final String version;
  final String contactCard;
  final String contactCardText;
  final String privacyCard;
  final String privacyCardText;
  final String newsCard;
  final String newsCardText;
  final String supportCard;
  final String supportCardText;
  final String reminderCard;
  final String reminderCardText;
}

class AppStrings {
  const AppStrings({
    required this.locale,
    required this.meta,
    required this.nav,
    required this.common,
    required this.footer,
    required this.home,
    required this.prayer,
    required this.quran,
    required this.services,
    required this.support,
    required this.contact,
    required this.announcements,
    required this.privacy,
    required this.error,
    required this.more,
  });

  final String locale;
  final MetaStrings meta;
  final NavStrings nav;
  final CommonStrings common;
  final FooterStrings footer;
  final HomeStrings home;
  final PrayerStrings prayer;
  final QuranStrings quran;
  final ServicesStrings services;
  final SupportStrings support;
  final ContactStrings contact;
  final AnnouncementsStrings announcements;
  final PrivacyStrings privacy;
  final ErrorStrings error;
  final MoreStrings more;

  String categoryLabel(String category) =>
      announcements.categories[category] ?? category;

  String topicLabel(String topic) => contact.topics[topic] ?? topic;

  static AppStrings of(String locale) => locale == 'en' ? en : sv;

  static const sv = AppStrings(
    locale: 'sv',
    meta: MetaStrings(localeName: 'Svenska', otherLocaleName: 'English'),
    nav: NavStrings(
      home: 'Hem',
      prayer: 'Bönetider',
      quran: 'Koranen',
      services: 'Verksamhet',
      support: 'Stöd Moskén',
      contact: 'Kontakt',
      news: 'Nyheter',
      privacy: 'Integritet',
      more: 'Mer',
      menu: 'Meny',
      language: 'Språkval',
      mainNav: 'Huvudmeny',
    ),
    common: CommonStrings(
      donate: 'Donera',
      copy: 'Kopiera',
      copied: 'Kopierat!',
      readMore: 'Läs mer',
      seeAll: 'Visa alla',
      back: 'Tillbaka',
      loading: 'Laddar…',
      today: 'Idag',
      live: 'Live',
      everyFriday: 'Varje fredag',
      close: 'Stäng',
      swish: 'Swish',
      bankgiro: 'Bankgiro',
      email: 'E-post',
      phone: 'Telefon',
      address: 'Adress',
    ),
    footer: FooterStrings(
      copyright: '© 2026 Halmstads Moské',
      address: 'Fredsgatan 15, 302 64 Halmstad',
      privacy: 'Integritetspolicy (GDPR)',
      builtNote: 'En plats för bön, kunskap och gemenskap.',
      congregation: 'Halmstads Islamiska Församling',
      explore: 'Innehåll',
      contact: 'Kontakt',
      support: 'Stöd moskén',
      orgNumber: 'Org.nr 849202-3992',
      scheduleNote: 'Bönetider enligt moskéns officiella schema',
      developedBy: 'Utvecklad ideellt av Myfasset AB',
    ),
    home: HomeStrings(
      heroTitle: 'Halmstads Moské',
      live: 'Live',
      nextPrayer: 'Nästa bön',
      countdownEyebrow: 'Countdown till nästa bön',
      nextPrayerIn: 'Nästa bön: {prayer} (om {time})',
      nextPrayerNow: 'Bön pågår: {prayer}',
      sunrise: 'Soluppgång',
      sunriseNote: 'Halmstad horisont',
      iqamahAt: 'Iqamah {time}',
      remaining: '{time} kvar',
      shuruq: 'Shuruq',
      fridayPrayer: "Fredagsbön (Jumu'ah)",
      khutbahAt: 'Khutbah: {time}',
      quranEyebrow: 'Utvalda suror från Koranen (med svensk översättning)',
      quranCredit:
          'Svensk tolkning av Mohammed Knut Bernström (Koranens budskap).',
      supportEyebrow: 'Stöd Moskén',
      supportText:
          'Ditt bidrag stärker vår gemenskap i Halmstad. Donationer tas emot via Swish eller Bankgiro.',
      liveUpdating: 'Halmstad, Sverige • Live uppdatering',
      inspirationLabel: 'Inspiration från Koranen',
      ayahLabel: 'Koranvers',
      duaLabel: 'Dua',
      daroodLabel: 'Darood',
      pauseSlideshow: 'Pausa automatisk bläddring',
      playSlideshow: 'Starta automatisk bläddring',
      showSlide: 'Visa post {n} av {total}',
      newsTitle: 'Nyheter & Verksamhet',
      newsSubtitle:
          'En öppen mötesplats för bön, kunskap och gemenskap i Halland.',
      showAllPrograms: 'Visa alla program',
      allNews: 'Visa alla nyheter',
      servicesEyebrow: 'Verksamhet',
      readAnnouncement: 'Läs mer',
      pinned: 'Fastnålad',
      remainingSuffix: 'kvar',
    ),
    prayer: PrayerStrings(
      title: 'Bönetider & Månadsschema',
      eyebrow: 'Live • Halmstad',
      nextIs: 'Nästa bön är {prayer} kl. {time} (Iqamah {iqamah})',
      nextIsNoIqamah: 'Nästa bön är {prayer} kl. {time}',
      timeLeft: 'Tid kvar',
      reminder: 'Påminnelse 15 min före bön',
      reminderNote:
          'Sparas endast lokalt i appen – inga spårningscookies eller konton.',
      reminderOn: 'Påminnelse aktiverad',
      reminderOff: 'Påminnelse avstängd',
      reminderBanner: 'Påminnelse: {prayer} om {time}',
      today: 'Idag',
      thisWeek: 'Denna vecka',
      monthTable: 'Månadstabell',
      prayerCol: 'Bön',
      adhanCol: 'Adhan',
      iqamahCol: 'Iqamah',
      statusCol: 'Status',
      nextPrayerStatus: 'Nästa bön',
      passedStatus: 'Passerad',
      notCongregation: 'Ej församlingsbön',
      offsetMinutes: '{n} min offset',
      fridayTitle: "Fredagsbön (Jumu'ah)",
      fridayEyebrow: 'Varje fredag',
      khutbah: 'Khutbah',
      jumuahIqamah: 'Bön (Iqamah)',
      jumuahNote:
          'Predikan hålls på svenska och arabiska. Kom gärna 15 minuter i förväg.',
      overrideBadge: 'Anpassad tid',
      notes: 'Notering',
      calendarTitle: 'Månadsschema',
      weekTitle: 'Denna vecka',
      dayTitle: 'Dagens bönetider',
      dateCol: 'Datum',
      jumuahShort: "Jumu'ah",
      prevMonth: 'Föregående månad',
      nextMonth: 'Nästa månad',
      currentMonth: 'Aktuell månad',
      downloadSchedule: 'Dela månadstabell',
      downloadCopied: 'Månadstabellen kopierades.',
      allTimesNote:
          'Alla tider anges i svensk tid (Europe/Stockholm) och kan justeras av moskéns administration.',
      sunriseLabel: 'Soluppgång',
      noTimes: 'Inga tider publicerade',
      todayLabel: 'Idag',
      tomorrowLabel: 'Imorgon',
      reminderEnabledSnack: 'Påminnelse aktiverad',
      reminderDisabledSnack: 'Påminnelse avstängd',
    ),
    quran: QuranStrings(
      eyebrow: 'Koranens budskap',
      title: 'Koranen',
      subtitle: 'Utvalda suror med arabisk text och svensk översättning.',
      credit: 'Svensk tolkning av Mohammed Knut Bernström (Koranens budskap).',
      translationNote:
          'Översättningen återges med tillstånd som citat i undervisningssyfte.',
      selectedSurahs: 'Utvalda Suror',
      transliterationOn: 'Translitterering: På',
      transliterationOff: 'Translitterering: Av',
      fontSizeDecrease: 'Minska textstorlek',
      fontSizeIncrease: 'Öka textstorlek',
      reciter: 'Recitation: Mishary Rashid Alafasy',
      play: 'Spela recitation',
      pause: 'Pausa recitation',
      playing: 'Spelar',
      verse: 'vers',
      verses: 'verser',
      meccan: 'Mekkansk',
      medinan: 'Medinensisk',
      back: 'Alla suror',
      translationSv: 'Svensk översättning (Bernström)',
      translationEn: 'Engelsk översättning',
      audioUnsupported: 'Ljuduppspelning är inte tillgänglig.',
      playingVerse: 'Spelar vers {n}',
      allVerses: 'Alla verser',
      listen: 'Lyssna',
      translationCreditShort: 'Bernström',
      ayahOfTheDay: 'Dagens vers',
      loadError: 'Kunde inte ladda ljudet. Försök igen.',
      chooseSurah: 'Välj sura',
      tapToListen: 'Tryck på play för att lyssna',
      audioLoading: 'Laddar ljud…',
    ),
    services: ServicesStrings(
      eyebrow: 'Tjänster & Program',
      title: 'Verksamhet i Halmstads Moské',
      subtitle:
          'Dagliga böner, undervisning, familjerådgivning och öppna studiebesök för hela samhället.',
      contact: 'Kontakta oss',
      register: 'Anmäl intresse',
      noServices: 'Verksamheter publiceras inom kort.',
      schedule: 'Tider',
    ),
    support: SupportStrings(
      eyebrow: 'Sadaqah & Gåvor',
      title: 'Stöd Halmstads Moské',
      subtitle:
          'Varje bidrag går oavkortat till moskéns dagliga drift, undervisning och gemenskap.',
      quickGift: 'Donera till moskén',
      donateCta: 'Donera via Swish',
      donateInfo:
          'Välj Swish eller Bankgiro och stöd moskéns verksamhet direkt.',
      recipient: 'Mottagare: {name}',
      copySwish: 'Kopiera Swish-nummer',
      copyBankgiro: 'Kopiera Bankgiro',
      chooseAmount: 'Välj belopp',
      customAmount: 'Valfritt belopp',
      bankgiro: 'Bankgiro',
      bankgiroNote: 'Märk betalningen med ”Gåva” eller ”Sadaqah”.',
      campaigns: 'Aktuella insamlingar',
      goal: 'Mål',
      raised: 'Insamlat',
      noCampaigns: 'Inga aktiva insamlingar just nu.',
      swishQr: 'Swish QR-kod',
      scan: 'Skanna med Swish',
      amountNote:
          'Beloppet anger en rekommenderad gåva – du väljer själv summa i Swish-appen.',
      monthlySupport: 'Månadsgivare',
      monthlySupportText:
          'Du kan lägga upp en återkommande banköverföring till Bankgirot via din bank.',
      copiedBankgiro: 'Bankgiro kopierat',
      copiedSwish: 'Swish-nummer kopierat',
    ),
    contact: ContactStrings(
      eyebrow: 'Besök & Kontakt',
      title: 'Kontakta Halmstads Moské',
      subtitle:
          'Välkommen att höra av dig för studiebesök, vigsel eller allmänna frågor.',
      findUs: 'Hitta till oss • Halmstad',
      address: 'Fredsgatan 15, 302 64 Halmstad',
      openingHours:
          'Öppettider: Dagligen 30 min före Fajr till 30 min efter Isha.',
      visitorGuide: 'Besöksguide för gäster & skolklasser',
      guide1: 'Skor tas av i entréhallen och placeras på skohyllorna.',
      guide2:
          'Vårdad och bekväm klädsel rekommenderas; huvudbonad finns att låna.',
      guide3: 'Fotografering är välkommen i samråd med värden efter visningen.',
      formTitle: 'Skicka ett meddelande',
      name: 'Namn',
      email: 'E-post',
      phone: 'Telefon',
      phoneOptional: 'Telefon (valfritt)',
      topic: 'Ämne',
      message: 'Meddelande',
      namePlaceholder: 'Ditt fullständiga namn',
      emailPlaceholder: 'namn@exempel.se',
      phonePlaceholder: '07X XXX XX XX',
      messagePlaceholder: 'Skriv ditt meddelande här...',
      send: 'Skicka meddelande',
      sending: 'Skickar…',
      success:
          'Tack för ditt meddelande! Vi återkommer så snart vi kan, vanligtvis inom två arbetsdagar.',
      error: 'Något gick fel. Kontrollera fälten och försök igen.',
      privacyNote:
          'Vi behandlar dina uppgifter enligt vår integritetspolicy och raderar ärenden senast 12 månader efter avslut.',
      consent: 'Jag har läst och godkänner integritetspolicyn.',
      addressLabel: 'Adress',
      emailLabel: 'E-post',
      phoneLabel: 'Telefon',
      visitUs: 'Besök oss',
      mapNote: 'Nära Halmstad centrum. Se kartan för vägbeskrivning.',
      openMap: 'Öppna karta',
      openEmail: 'Skicka e-post',
      mailFallback: 'Ingen e-postapp hittades',
      mailFallbackNote:
          'Kopiera adressen nedan och skicka ditt meddelande från din e-posttjänst.',
      requiredField: 'Fyll i detta fält',
      invalidEmail: 'Ange en giltig e-postadress',
      consentRequired: 'Du behöver godkänna integritetspolicyn',
      topics: {
        'ALLMANT': 'Allmänt',
        'SKOLBESOK': 'Skolbesök',
        'VIGSEL': 'Vigsel',
        'BEGRAVNING': 'Begravning',
        'OVRIGT': 'Övrigt',
      },
    ),
    announcements: AnnouncementsStrings(
      eyebrow: 'Nyheter',
      title: 'Nyheter & evenemang',
      subtitle:
          'Meddelanden, aktiviteter och viktig information från Halmstads Moské.',
      empty: 'Det finns inga publicerade nyheter just nu.',
      pinned: 'Fastnålad',
      backHome: 'Till startsidan',
      validUntil: 'Gäller till {date}',
      startsAt: 'Startar {date}',
      categories: {
        'NYHET': 'Nyhet',
        'VIKTIGT': 'Viktigt',
        'EVENEMANG': 'Evenemang',
        'UNDERVISNING': 'Undervisning',
        'INSAMLING': 'Insamling',
        'BON': 'Bön',
        'UNGDOM': 'Ungdom',
      },
    ),
    privacy: PrivacyStrings(
      eyebrow: 'EU:s Dataskyddsförordning (GDPR 2016/679)',
      title: 'Integritetspolicy',
      updated:
          'Senast uppdaterad: 13 december 2026 • Gäller för Halmstads Moské',
      intro:
          'Den här policyn förklarar hur Halmstads Moské behandlar personuppgifter när du använder vår app, kontaktar oss eller stöder moskén. Vi samlar inte in mer information än vad som behövs.',
      sections: [
        PrivacySectionStrings(
          title: '1. Personuppgiftsansvarig',
          paragraphs: [
            'Halmstads Islamiska Församling (Halmstads Moské), Fredsgatan 15, 302 64 Halmstad, ansvarar för behandlingen av dina personuppgifter i enlighet med EU:s dataskyddsförordning (GDPR).',
            'Frågor om dataskydd skickas till kansliet via kontaktformuläret eller till adressen ovan.',
          ],
        ),
        PrivacySectionStrings(
          title: '2. Uppgifter vi behandlar',
          paragraphs: [
            'Vi behandlar endast de uppgifter som behövs för att kunna svara dig och fullgöra våra åtaganden:',
          ],
          bullets: [
            'Kontaktformulär: namn, e-postadress, eventuellt telefonnummer, ämne och meddelande.',
            'Skolbesök och bokningar: namn, skola/förening, e-post, telefon och önskat datum.',
            'Vigsel och begravning: namn, kontaktuppgifter och de uppgifter som ärendet kräver.',
            'Donationer: betalningsreferens och uppgifter som behövs enligt bokföringslagen. Vi lagrar aldrig kort- eller bankuppgifter i appen.',
          ],
        ),
        PrivacySectionStrings(
          title: '3. Rättslig grund',
          paragraphs: [
            'Behandlingen sker med stöd av ditt samtycke när du skickar ett meddelande, fullgörelse av avtal eller rättslig förpliktelse (t.ex. bokföring) samt berättigat intresse av att kunna besvara förfrågningar och bedriva verksamheten.',
            'Du kan när som helst återkalla ditt samtycke. Det påverkar inte behandling som redan skett med stöd av samtycket.',
          ],
        ),
        PrivacySectionStrings(
          title: '4. Kontaktformulär och ärenden',
          paragraphs: [
            'När du skickar ett meddelande skapas ett e-postutkast i din egen e-postapp. Appen skickar inga uppgifter till en server och lagrar inget meddelande på enheten.',
            'Uppgifterna används inte för marknadsföring och delas inte med tredje part i marknadsföringssyfte. Ärenden raderas senast 12 månader efter att de avslutats, om inte längre lagring krävs enligt lag.',
          ],
        ),
        PrivacySectionStrings(
          title: '5. Cookies och lokal lagring',
          paragraphs: [
            'Appen använder inga spårnings-, statistik- eller marknadsföringscookies. Endast tekniskt nödvändiga inställningar sparas lokalt på din enhet:',
          ],
          bullets: [
            'Språkval (SV/EN) sparas lokalt så att appen visas på valt språk.',
            'Påminnelseinställningen för bönetider sparas endast lokalt på enheten.',
            'Läsinställningar för Koranen (translitterering och textstorlek) sparas lokalt.',
          ],
        ),
        PrivacySectionStrings(
          title: '6. Donationer och betalningar',
          paragraphs: [
            'Swish- och Bankgiro-betalningar hanteras av respektive betaltjänst. Halmstads Moské tar inte emot eller lagrar kort- eller kontouppgifter i appen.',
            'Betalningsreferenser sparas i enlighet med svensk bokföringslag (normalt sju år). Vi registrerar inte fler uppgifter än vad som behövs för att kunna redovisa gåvan.',
          ],
        ),
        PrivacySectionStrings(
          title: '7. Lagringstider',
          paragraphs: ['Vi tillämpar följande principer för lagring:'],
          bullets: [
            'Kontaktärenden: högst 12 månader efter avslutat ärende.',
            'Bokningar och evenemangsanmälningar: till och med 3 månader efter evenemanget.',
            'Bokföringsunderlag för donationer: enligt lag, normalt sju år.',
            'Tekniska serverloggar: högst 30 dagar, om de alls sparas.',
          ],
        ),
        PrivacySectionStrings(
          title: '8. Ingen onödig spårning',
          paragraphs: [
            'Vi använder ingen extern annonsering, inga tredjepartspixlar och ingen beteendespårning. Appen laddar endast de resurser som behövs för att visa innehållet och spela upp koranrecitationer.',
            'Inbäddade medier och externa länkar kan ha egna integritetspolicyn; vi ansvarar inte för tredje parts behandling.',
          ],
        ),
        PrivacySectionStrings(
          title: '9. Dina rättigheter enligt GDPR',
          paragraphs: [
            'Du har rätt till tillgång (registerutdrag), rättelse, radering, begränsning av behandling, dataportabilitet och att invända mot behandling som sker med stöd av berättigat intresse.',
            'Begär ett registerutdrag eller radering via kontaktformuläret. Vi svarar inom en månad. Du kan även lämna klagomål till Integritetsskyddsmyndigheten (IMY).',
          ],
        ),
        PrivacySectionStrings(
          title: '10. Säkerhet',
          paragraphs: [
            'Åtkomst till administrativa system kräver autentisering med individuella konton. Lösenord lagras hashade, sessioner är tidsbegränsade och överförs krypterat. Vi begränsar åtkomst till personuppgifter till personer som behöver dem i sitt uppdrag.',
          ],
        ),
        PrivacySectionStrings(
          title: '11. Ändringar av policyn',
          paragraphs: [
            'Om policyn ändras publiceras den uppdaterade versionen på denna sida med nytt datum. Väsentliga ändringar meddelas även på startsidan.',
          ],
        ),
        PrivacySectionStrings(
          title: '12. Kontakt',
          paragraphs: [
            'Halmstads Moské, Fredsgatan 15, 302 64 Halmstad. Använd kontaktformuläret för frågor om personuppgifter, eller kontakta Integritetsskyddsmyndigheten (IMY) om du anser att vi behandlar dina uppgifter felaktigt.',
          ],
        ),
      ],
    ),
    error: ErrorStrings(
      title: 'Sidan hittades inte',
      description: 'Sidan du letar efter finns inte eller har flyttats.',
      backHome: 'Till startsidan',
      generic: 'Något gick fel. Försök igen om en stund.',
    ),
    more: MoreStrings(
      eyebrow: 'Meny',
      title: 'Mer',
      subtitle: 'Allt som inte får plats i bottenmenyn – samlat på ett ställe.',
      language: 'Språk',
      languageNote: 'Appen är tillgänglig på svenska och engelska.',
      about: 'Om appen',
      aboutText:
          'Halmstads Moské är en plats för bön, kunskap och gemenskap i Halland. Den här appen samlar moskéns bönetider, koranläsning och verksamhet.',
      version: 'Version',
      contactCard: 'Kontakt & besök',
      contactCardText: 'Adress, öppettider och kontaktformulär.',
      privacyCard: 'Integritetspolicy',
      privacyCardText: 'Hur vi hanterar personuppgifter enligt GDPR.',
      newsCard: 'Nyheter',
      newsCardText: 'Nyheter, evenemang och information från moskén.',
      supportCard: 'Stöd moskén',
      supportCardText: 'Swish, Bankgiro och aktuella insamlingar.',
      reminderCard: 'Bönetider',
      reminderCardText: 'Dagens tider, veckoschema och månadstabell.',
    ),
  );

  static const en = AppStrings(
    locale: 'en',
    meta: MetaStrings(localeName: 'English', otherLocaleName: 'Svenska'),
    nav: NavStrings(
      home: 'Home',
      prayer: 'Prayer Times',
      quran: 'The Quran',
      services: 'Activities',
      support: 'Support the Mosque',
      contact: 'Contact',
      news: 'News',
      privacy: 'Privacy',
      more: 'More',
      menu: 'Menu',
      language: 'Language',
      mainNav: 'Main navigation',
    ),
    common: CommonStrings(
      donate: 'Donate',
      copy: 'Copy',
      copied: 'Copied!',
      readMore: 'Read more',
      seeAll: 'See all',
      back: 'Back',
      loading: 'Loading…',
      today: 'Today',
      live: 'Live',
      everyFriday: 'Every Friday',
      close: 'Close',
      swish: 'Swish',
      bankgiro: 'Bankgiro',
      email: 'Email',
      phone: 'Phone',
      address: 'Address',
    ),
    footer: FooterStrings(
      copyright: '© 2026 Halmstad Mosque',
      address: 'Fredsgatan 15, 302 64 Halmstad',
      privacy: 'Privacy Policy (GDPR)',
      builtNote: 'A place for prayer, knowledge and community.',
      congregation: 'Halmstad Islamic Congregation',
      explore: 'Explore',
      contact: 'Contact',
      support: 'Support the mosque',
      orgNumber: 'Org. no 849202-3992',
      scheduleNote: "Prayer times follow the mosque's official schedule",
      developedBy: 'Developed voluntarily by Myfasset AB',
    ),
    home: HomeStrings(
      heroTitle: 'Halmstad Mosque',
      live: 'Live',
      nextPrayer: 'Next prayer',
      countdownEyebrow: 'Countdown to the next prayer',
      nextPrayerIn: 'Next prayer: {prayer} (in {time})',
      nextPrayerNow: 'Prayer in progress: {prayer}',
      sunrise: 'Sunrise',
      sunriseNote: 'Halmstad horizon',
      iqamahAt: 'Iqamah {time}',
      remaining: '{time} remaining',
      shuruq: 'Shuruq',
      fridayPrayer: "Friday prayer (Jumu'ah)",
      khutbahAt: 'Khutbah: {time}',
      quranEyebrow: 'Selected surahs from the Quran (with Swedish translation)',
      quranCredit:
          'Swedish interpretation by Mohammed Knut Bernström (Koranens budskap).',
      supportEyebrow: 'Support the Mosque',
      supportText:
          'Your contribution strengthens our community in Halmstad. Donations are received via Swish or Bankgiro.',
      liveUpdating: 'Halmstad, Sweden • Live updates',
      inspirationLabel: 'Inspiration from the Quran',
      ayahLabel: 'Quran verse',
      duaLabel: 'Dua',
      daroodLabel: 'Darood',
      pauseSlideshow: 'Pause automatic rotation',
      playSlideshow: 'Start automatic rotation',
      showSlide: 'Show item {n} of {total}',
      newsTitle: 'News & Activities',
      newsSubtitle:
          'An open meeting place for prayer, knowledge and community in Halland.',
      showAllPrograms: 'See all programmes',
      allNews: 'See all news',
      servicesEyebrow: 'Activities',
      readAnnouncement: 'Read more',
      pinned: 'Pinned',
      remainingSuffix: 'left',
    ),
    prayer: PrayerStrings(
      title: 'Prayer Times & Monthly Schedule',
      eyebrow: 'Live • Halmstad',
      nextIs: 'Next prayer is {prayer} at {time} (Iqamah {iqamah})',
      nextIsNoIqamah: 'Next prayer is {prayer} at {time}',
      timeLeft: 'Time left',
      reminder: 'Remind me 15 min before prayer',
      reminderNote:
          'Stored locally in the app only – no tracking cookies or accounts.',
      reminderOn: 'Reminder enabled',
      reminderOff: 'Reminder disabled',
      reminderBanner: 'Reminder: {prayer} in {time}',
      today: 'Today',
      thisWeek: 'This week',
      monthTable: 'Monthly table',
      prayerCol: 'Prayer',
      adhanCol: 'Adhan',
      iqamahCol: 'Iqamah',
      statusCol: 'Status',
      nextPrayerStatus: 'Next prayer',
      passedStatus: 'Passed',
      notCongregation: 'Not a congregational prayer',
      offsetMinutes: '{n} min offset',
      fridayTitle: "Friday prayer (Jumu'ah)",
      fridayEyebrow: 'Every Friday',
      khutbah: 'Khutbah',
      jumuahIqamah: 'Prayer (Iqamah)',
      jumuahNote:
          'The sermon is delivered in Swedish and Arabic. Please arrive 15 minutes early.',
      overrideBadge: 'Custom time',
      notes: 'Note',
      calendarTitle: 'Monthly schedule',
      weekTitle: 'This week',
      dayTitle: "Today's prayer times",
      dateCol: 'Date',
      jumuahShort: "Jumu'ah",
      prevMonth: 'Previous month',
      nextMonth: 'Next month',
      currentMonth: 'Current month',
      downloadSchedule: 'Share monthly timetable',
      downloadCopied: 'The monthly timetable was copied.',
      allTimesNote:
          'All times are in Swedish time (Europe/Stockholm) and may be adjusted by the mosque administration.',
      sunriseLabel: 'Sunrise',
      noTimes: 'No published times',
      todayLabel: 'Today',
      tomorrowLabel: 'Tomorrow',
      reminderEnabledSnack: 'Reminder enabled',
      reminderDisabledSnack: 'Reminder disabled',
    ),
    quran: QuranStrings(
      eyebrow: 'The Message of the Quran',
      title: 'The Quran',
      subtitle: 'Selected surahs with Arabic text and Swedish translation.',
      credit:
          'Swedish interpretation by Mohammed Knut Bernström (Koranens budskap).',
      translationNote:
          'Quoted for educational purposes with attribution to the translator.',
      selectedSurahs: 'Selected Surahs',
      transliterationOn: 'Transliteration: On',
      transliterationOff: 'Transliteration: Off',
      fontSizeDecrease: 'Decrease text size',
      fontSizeIncrease: 'Increase text size',
      reciter: 'Recitation: Mishary Rashid Alafasy',
      play: 'Play recitation',
      pause: 'Pause recitation',
      playing: 'Playing',
      verse: 'verse',
      verses: 'verses',
      meccan: 'Meccan',
      medinan: 'Medinan',
      back: 'All surahs',
      translationSv: 'Swedish translation (Bernström)',
      translationEn: 'English translation',
      audioUnsupported: 'Audio playback is unavailable.',
      playingVerse: 'Playing verse {n}',
      allVerses: 'All verses',
      listen: 'Listen',
      translationCreditShort: 'Bernström',
      ayahOfTheDay: 'Verse of the day',
      loadError: 'Could not load the audio. Please try again.',
      chooseSurah: 'Choose surah',
      tapToListen: 'Tap play to listen',
      audioLoading: 'Loading audio…',
    ),
    services: ServicesStrings(
      eyebrow: 'Services & Programmes',
      title: 'Activities at Halmstad Mosque',
      subtitle:
          'Daily prayers, education, family counselling and open school visits for the whole community.',
      contact: 'Contact us',
      register: 'Register interest',
      noServices: 'Activities will be published shortly.',
      schedule: 'Schedule',
    ),
    support: SupportStrings(
      eyebrow: 'Sadaqah & Gifts',
      title: 'Support Halmstad Mosque',
      subtitle:
          "Every contribution goes directly to the mosque's daily operations, education and community.",
      quickGift: 'Donate to the mosque',
      donateCta: 'Donate via Swish',
      donateInfo: 'Choose Swish or Bankgiro to support the mosque directly.',
      recipient: 'Recipient: {name}',
      copySwish: 'Copy Swish number',
      copyBankgiro: 'Copy Bankgiro',
      chooseAmount: 'Choose amount',
      customAmount: 'Custom amount',
      bankgiro: 'Bankgiro',
      bankgiroNote: 'Mark the payment with “Gift” or “Sadaqah”.',
      campaigns: 'Current fundraisers',
      goal: 'Goal',
      raised: 'Raised',
      noCampaigns: 'No active fundraisers right now.',
      swishQr: 'Swish QR code',
      scan: 'Scan with Swish',
      amountNote:
          'The amount is a suggested gift – you choose the final sum in the Swish app.',
      monthlySupport: 'Monthly donors',
      monthlySupportText:
          'You can set up a recurring bank transfer to the Bankgiro through your bank.',
      copiedBankgiro: 'Bankgiro copied',
      copiedSwish: 'Swish number copied',
    ),
    contact: ContactStrings(
      eyebrow: 'Visit & Contact',
      title: 'Contact Halmstad Mosque',
      subtitle:
          'Get in touch about school visits, marriage or general questions.',
      findUs: 'Find us • Halmstad',
      address: 'Fredsgatan 15, 302 64 Halmstad',
      openingHours:
          'Opening hours: Daily from 30 minutes before Fajr until 30 minutes after Isha.',
      visitorGuide: 'Visitor guide for guests & school classes',
      guide1:
          'Shoes are removed in the entrance hall and placed on the shoe racks.',
      guide2:
          'Modest, comfortable clothing is recommended; headscarves are available to borrow.',
      guide3:
          'Photography is welcome in consultation with the host after the tour.',
      formTitle: 'Send a message',
      name: 'Name',
      email: 'Email',
      phone: 'Phone',
      phoneOptional: 'Phone (optional)',
      topic: 'Topic',
      message: 'Message',
      namePlaceholder: 'Your full name',
      emailPlaceholder: 'name@example.com',
      phonePlaceholder: '+46 7X XXX XX XX',
      messagePlaceholder: 'Write your message here...',
      send: 'Send message',
      sending: 'Sending…',
      success:
          'Thank you for your message! We will get back to you as soon as possible, usually within two working days.',
      error: 'Something went wrong. Check the fields and try again.',
      privacyNote:
          'We process your data according to our privacy policy and delete enquiries no later than 12 months after closing.',
      consent: 'I have read and accept the privacy policy.',
      addressLabel: 'Address',
      emailLabel: 'Email',
      phoneLabel: 'Phone',
      visitUs: 'Visit us',
      mapNote: 'Near central Halmstad. Use the map for directions.',
      openMap: 'Open map',
      openEmail: 'Send email',
      mailFallback: 'No email app found',
      mailFallbackNote:
          'Copy the address below and send your message from your email service.',
      requiredField: 'Please fill in this field',
      invalidEmail: 'Enter a valid email address',
      consentRequired: 'You need to accept the privacy policy',
      topics: {
        'ALLMANT': 'General',
        'SKOLBESOK': 'School visit',
        'VIGSEL': 'Marriage',
        'BEGRAVNING': 'Funeral',
        'OVRIGT': 'Other',
      },
    ),
    announcements: AnnouncementsStrings(
      eyebrow: 'News',
      title: 'News & Events',
      subtitle:
          'Announcements, activities and important information from Halmstad Mosque.',
      empty: 'There are no published news items at the moment.',
      pinned: 'Pinned',
      backHome: 'Back to home',
      validUntil: 'Valid until {date}',
      startsAt: 'Starts {date}',
      categories: {
        'NYHET': 'News',
        'VIKTIGT': 'Important',
        'EVENEMANG': 'Event',
        'UNDERVISNING': 'Education',
        'INSAMLING': 'Fundraising',
        'BON': 'Prayer',
        'UNGDOM': 'Youth',
      },
    ),
    privacy: PrivacyStrings(
      eyebrow: 'EU General Data Protection Regulation (GDPR 2016/679)',
      title: 'Privacy Policy',
      updated: 'Last updated: 13 December 2026 • Applies to Halmstad Mosque',
      intro:
          'This policy explains how Halmstad Mosque processes personal data when you use our app, contact us or support the mosque. We do not collect more information than necessary.',
      sections: [
        PrivacySectionStrings(
          title: '1. Data controller',
          paragraphs: [
            'Halmstads Islamiska Församling (Halmstad Mosque), Fredsgatan 15, 302 64 Halmstad, is the controller of your personal data under the EU General Data Protection Regulation (GDPR).',
            'Questions about data protection can be sent to the office via the contact form or to the address above.',
          ],
        ),
        PrivacySectionStrings(
          title: '2. Data we process',
          paragraphs: [
            'We only process the data needed to respond to you and fulfil our commitments:',
          ],
          bullets: [
            'Contact form: name, email address, optional phone number, topic and message.',
            'School visits and bookings: name, school/organisation, email, phone and requested date.',
            'Marriage and funerals: names, contact details and information required for the matter.',
            'Donations: payment reference and information required by Swedish bookkeeping law. We never store card or bank details in the app.',
          ],
        ),
        PrivacySectionStrings(
          title: '3. Legal basis',
          paragraphs: [
            'Processing is based on your consent when you send a message, performance of a contract or legal obligation (e.g. accounting), and our legitimate interest in responding to enquiries and running the mosque activities.',
            'You may withdraw consent at any time. This does not affect processing already carried out based on consent.',
          ],
        ),
        PrivacySectionStrings(
          title: '4. Contact form and enquiries',
          paragraphs: [
            'When you send a message, an email draft is created in your own email app. The app does not send any data to a server and does not store your message on the device.',
            'The data is not used for marketing and is not shared with third parties for marketing purposes. Enquiries are deleted no later than 12 months after closure unless longer storage is required by law.',
          ],
        ),
        PrivacySectionStrings(
          title: '5. Cookies and local storage',
          paragraphs: [
            'The app uses no tracking, analytics or marketing cookies. Only technically necessary settings are stored locally on your device:',
          ],
          bullets: [
            'Language choice (SV/EN) is stored locally so the app is shown in your chosen language.',
            'The prayer reminder setting is stored only locally on the device.',
            'Quran reading settings (transliteration and text size) are stored locally.',
          ],
        ),
        PrivacySectionStrings(
          title: '6. Donations and payments',
          paragraphs: [
            'Swish and Bankgiro payments are handled by the respective payment service. Halmstad Mosque does not receive or store card or account details in the app.',
            'Payment references are stored in accordance with Swedish bookkeeping law (normally seven years). We do not record more data than necessary to account for the gift.',
          ],
        ),
        PrivacySectionStrings(
          title: '7. Retention periods',
          paragraphs: ['We apply the following retention principles:'],
          bullets: [
            'Contact enquiries: no more than 12 months after closure.',
            'Bookings and event registrations: until three months after the event.',
            'Accounting records for donations: as required by law, normally seven years.',
            'Technical server logs: no more than 30 days, if stored at all.',
          ],
        ),
        PrivacySectionStrings(
          title: '8. No unnecessary tracking',
          paragraphs: [
            'We use no external advertising, no third-party pixels and no behavioural tracking. The app only loads the resources needed to display content and play Quran recitations.',
            'Embedded media and external links may have their own privacy policies; we are not responsible for third-party processing.',
          ],
        ),
        PrivacySectionStrings(
          title: '9. Your rights under GDPR',
          paragraphs: [
            'You have the right to access (data extract), rectification, erasure, restriction of processing, data portability and to object to processing based on legitimate interest.',
            'Request an extract or erasure via the contact form. We respond within one month. You may also lodge a complaint with the Swedish Authority for Privacy Protection (IMY).',
          ],
        ),
        PrivacySectionStrings(
          title: '10. Security',
          paragraphs: [
            'Access to administrative systems requires authentication with individual accounts. Passwords are stored hashed, sessions are time-limited and transmitted encrypted. Access to personal data is limited to people who need it for their role.',
          ],
        ),
        PrivacySectionStrings(
          title: '11. Changes to this policy',
          paragraphs: [
            'If the policy changes, the updated version is published on this page with a new date. Material changes are also announced on the home page.',
          ],
        ),
        PrivacySectionStrings(
          title: '12. Contact',
          paragraphs: [
            'Halmstad Mosque, Fredsgatan 15, 302 64 Halmstad. Use the contact form for questions about personal data, or contact the Swedish Authority for Privacy Protection (IMY) if you believe we process your data incorrectly.',
          ],
        ),
      ],
    ),
    error: ErrorStrings(
      title: 'Page not found',
      description: 'The page you are looking for does not exist or has moved.',
      backHome: 'Back to home',
      generic: 'Something went wrong. Please try again shortly.',
    ),
    more: MoreStrings(
      eyebrow: 'Menu',
      title: 'More',
      subtitle: 'Everything that does not fit in the bottom navigation.',
      language: 'Language',
      languageNote: 'The app is available in Swedish and English.',
      about: 'About the app',
      aboutText:
          'Halmstad Mosque is a place for prayer, knowledge and community in Halland. This app brings together prayer times, Quran reading and the mosque activities.',
      version: 'Version',
      contactCard: 'Contact & visit',
      contactCardText: 'Address, opening hours and contact form.',
      privacyCard: 'Privacy policy',
      privacyCardText: 'How we handle personal data under GDPR.',
      newsCard: 'News',
      newsCardText: 'News, events and information from the mosque.',
      supportCard: 'Support the mosque',
      supportCardText: 'Swish, Bankgiro and current fundraisers.',
      reminderCard: 'Prayer times',
      reminderCardText: "Today's times, weekly schedule and monthly table.",
    ),
  );
}
