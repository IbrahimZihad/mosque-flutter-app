class Announcement {
  const Announcement({
    required this.id,
    required this.titleSv,
    required this.titleEn,
    required this.bodySv,
    required this.bodyEn,
    required this.category,
    required this.pinned,
    this.published = true,
    this.startsAt,
    this.endsAt,
  });

  final String id;
  final String titleSv;
  final String titleEn;
  final String bodySv;
  final String bodyEn;
  final String category;
  final bool pinned;
  final bool published;
  final DateTime? startsAt;
  final DateTime? endsAt;

  String title(String locale) => locale == 'sv' ? titleSv : titleEn;
  String body(String locale) => locale == 'sv' ? bodySv : bodyEn;
}

class ServiceProgram {
  const ServiceProgram({
    required this.slug,
    required this.titleSv,
    required this.titleEn,
    required this.descriptionSv,
    required this.descriptionEn,
    required this.scheduleSv,
    required this.scheduleEn,
    required this.icon,
    this.contactInfo,
    this.registrationUrl,
  });

  final String slug;
  final String titleSv;
  final String titleEn;
  final String descriptionSv;
  final String descriptionEn;
  final String scheduleSv;
  final String scheduleEn;
  final String icon;
  final String? contactInfo;
  final String? registrationUrl;

  String title(String locale) => locale == 'sv' ? titleSv : titleEn;
  String description(String locale) =>
      locale == 'sv' ? descriptionSv : descriptionEn;
  String schedule(String locale) => locale == 'sv' ? scheduleSv : scheduleEn;
}

class DonationCampaign {
  const DonationCampaign({
    required this.id,
    required this.titleSv,
    required this.titleEn,
    required this.descriptionSv,
    required this.descriptionEn,
    required this.goalAmount,
    required this.currentAmount,
  });

  final String id;
  final String titleSv;
  final String titleEn;
  final String descriptionSv;
  final String descriptionEn;
  final int goalAmount;
  final int currentAmount;

  String title(String locale) => locale == 'sv' ? titleSv : titleEn;
  String description(String locale) =>
      locale == 'sv' ? descriptionSv : descriptionEn;
}

class DonationInfo {
  const DonationInfo({
    required this.swishNumber,
    required this.bankgiro,
    required this.recipientName,
    required this.descriptionSv,
    required this.descriptionEn,
    required this.bankgiroNoteSv,
    required this.bankgiroNoteEn,
  });

  final String swishNumber;
  final String bankgiro;
  final String recipientName;
  final String descriptionSv;
  final String descriptionEn;
  final String bankgiroNoteSv;
  final String bankgiroNoteEn;

  String description(String locale) =>
      locale == 'sv' ? descriptionSv : descriptionEn;
  String bankgiroNote(String locale) =>
      locale == 'sv' ? bankgiroNoteSv : bankgiroNoteEn;
}

enum InspirationKind { ayah, dua, darood }

class InspirationItem {
  const InspirationItem({
    required this.id,
    required this.kind,
    required this.arabic,
    required this.sv,
    required this.en,
    required this.referenceSv,
    required this.referenceEn,
  });

  final String id;
  final InspirationKind kind;
  final String arabic;
  final String sv;
  final String en;
  final String referenceSv;
  final String referenceEn;

  String text(String locale) => locale == 'sv' ? sv : en;
  String reference(String locale) => locale == 'sv' ? referenceSv : referenceEn;
}
