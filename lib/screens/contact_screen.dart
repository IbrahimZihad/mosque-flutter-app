import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../data/site_content.dart';
import '../l10n/app_strings.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';

/// Port av webbplatsens kontaktsida (src/app/(site)/kontakt/page.tsx).
/// Formuläret har ingen server – det skapar ett e-postutkast via `mailto:`.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  static const _topics = <String>[
    'ALLMANT',
    'SKOLBESOK',
    'VIGSEL',
    'BEGRAVNING',
    'OVRIGT',
  ];

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();

  String _topic = 'ALLMANT';
  bool _consent = false;
  bool _sending = false;
  bool _sent = false;
  String? _formError;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final strings = AppScope.read(context).strings;
    FocusScope.of(context).unfocus();
    setState(() => _formError = null);

    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_consent) {
      setState(() => _formError = strings.contact.consentRequired);
      return;
    }

    final name = _name.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();
    final topicLabel = strings.topicLabel(_topic);
    final body = <String>[
      '${strings.contact.name}: $name',
      '${strings.contact.email}: $email',
      if (phone.isNotEmpty) '${strings.contact.phone}: $phone',
      '${strings.contact.topic}: $topicLabel',
      '',
      _message.text.trim(),
    ].join('\n');
    final subject = '$topicLabel – ${strings.contact.formTitle} ($name)';
    final uri = Uri.parse(
      'mailto:${SiteContent.contactEmail}'
      '?subject=${Uri.encodeComponent(subject)}'
      '&body=${Uri.encodeComponent(body)}',
    );

    setState(() => _sending = true);
    var launched = false;
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
    if (!mounted) return;
    setState(() {
      _sending = false;
      if (launched) _sent = true;
    });
    if (!launched) {
      await _showMailFallback();
    }
  }

  Future<void> _showMailFallback() async {
    final strings = AppScope.read(context).strings;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(strings.contact.mailFallback),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.contact.mailFallbackNote,
                style: Theme.of(dialogContext).textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              const SelectableText(
                SiteContent.contactEmail,
                style: TextStyle(
                  color: AppColors.luminousGold,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await Clipboard.setData(
                  const ClipboardData(text: SiteContent.contactEmail),
                );
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(strings.common.copied)),
                  );
                }
              },
              child: Text(strings.common.copy),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(strings.common.close),
            ),
          ],
        );
      },
    );
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _name.clear();
    _email.clear();
    _phone.clear();
    _message.clear();
    setState(() {
      _sent = false;
      _consent = false;
      _topic = 'ALLMANT';
      _formError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;

    return PageEnter(
      child: PageScroll(
        storageKey: 'contact_scroll',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageIntro(
              eyebrow: strings.contact.eyebrow,
              title: strings.contact.title,
              description: strings.contact.subtitle,
            ),
            const SizedBox(height: 26),
            LayoutBuilder(
              builder: (context, constraints) {
                final form = _sent
                    ? _SuccessPanel(strings: strings, onReset: _resetForm)
                    : _ContactFormCard(
                        formKey: _formKey,
                        strings: strings,
                        topics: _topics,
                        topic: _topic,
                        name: _name,
                        email: _email,
                        phone: _phone,
                        message: _message,
                        consent: _consent,
                        sending: _sending,
                        formError: _formError,
                        onTopicChanged: (value) =>
                            setState(() => _topic = value),
                        onConsentChanged: (value) =>
                            setState(() => _consent = value ?? false),
                        onSubmit: _submit,
                        onOpenPrivacy: () =>
                            widget.onNavigate(AppDestination.privacy),
                      );
                final aside = _ContactAside(
                    strings: strings, onNavigate: widget.onNavigate);

                if (constraints.maxWidth >= 980) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 7, child: form),
                      const SizedBox(width: 20),
                      Expanded(flex: 5, child: aside),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    form,
                    const SizedBox(height: 20),
                    aside,
                  ],
                );
              },
            ),
            AppFooter(onNavigate: widget.onNavigate),
          ],
        ),
      ),
    );
  }
}

class _ContactFormCard extends StatelessWidget {
  const _ContactFormCard({
    required this.formKey,
    required this.strings,
    required this.topics,
    required this.topic,
    required this.name,
    required this.email,
    required this.phone,
    required this.message,
    required this.consent,
    required this.sending,
    required this.formError,
    required this.onTopicChanged,
    required this.onConsentChanged,
    required this.onSubmit,
    required this.onOpenPrivacy,
  });

  final GlobalKey<FormState> formKey;
  final AppStrings strings;
  final List<String> topics;
  final String topic;
  final TextEditingController name;
  final TextEditingController email;
  final TextEditingController phone;
  final TextEditingController message;
  final bool consent;
  final bool sending;
  final String? formError;
  final ValueChanged<String> onTopicChanged;
  final ValueChanged<bool?> onConsentChanged;
  final VoidCallback onSubmit;
  final VoidCallback onOpenPrivacy;

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return strings.contact.requiredField;
    }
    return null;
  }

  String? _emailValidator(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return strings.contact.requiredField;
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text);
    return valid ? null : strings.contact.invalidEmail;
  }

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      radius: 18,
      padding: const EdgeInsets.all(22),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              strings.contact.formTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            if (formError != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.error.withOpacity(0.5),
                  ),
                ),
                child: Text(
                  formError!,
                  style: const TextStyle(
                    color: AppColors.error,
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            LayoutBuilder(
              builder: (context, constraints) {
                final nameField = TextFormField(
                  controller: name,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                  decoration: InputDecoration(
                    labelText: strings.contact.name,
                    hintText: strings.contact.namePlaceholder,
                  ),
                  validator: _required,
                );
                final emailField = TextFormField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  decoration: InputDecoration(
                    labelText: strings.contact.email,
                    hintText: strings.contact.emailPlaceholder,
                  ),
                  validator: _emailValidator,
                );
                if (constraints.maxWidth >= 560) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: nameField),
                      const SizedBox(width: 12),
                      Expanded(child: emailField),
                    ],
                  );
                }
                return Column(
                  children: [
                    nameField,
                    const SizedBox(height: 12),
                    emailField,
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final phoneField = TextFormField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  decoration: InputDecoration(
                    labelText: strings.contact.phoneOptional,
                    hintText: strings.contact.phonePlaceholder,
                  ),
                );
                final topicField = DropdownButtonFormField<String>(
                  value: topic,
                  isExpanded: true,
                  dropdownColor: AppColors.richNavy,
                  decoration: InputDecoration(
                    labelText: strings.contact.topic,
                  ),
                  items: [
                    for (final value in topics)
                      DropdownMenuItem<String>(
                        value: value,
                        child: Text(strings.topicLabel(value)),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) onTopicChanged(value);
                  },
                );
                if (constraints.maxWidth >= 560) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: phoneField),
                      const SizedBox(width: 12),
                      Expanded(child: topicField),
                    ],
                  );
                }
                return Column(
                  children: [
                    phoneField,
                    const SizedBox(height: 12),
                    topicField,
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: message,
              minLines: 6,
              maxLines: 12,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                labelText: strings.contact.message,
                hintText: strings.contact.messagePlaceholder,
                alignLabelWithHint: true,
              ),
              validator: _required,
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: consent,
                    onChanged: onConsentChanged,
                    side: BorderSide(
                      color: AppColors.antiqueGold.withOpacity(0.5),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        strings.contact.consent,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextButton(
                        onPressed: onOpenPrivacy,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          minimumSize: const Size(0, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(strings.footer.privacy),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              strings.contact.privacyNote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.warmSand.withOpacity(0.72),
                  ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: sending ? null : onSubmit,
              icon: sending
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send_outlined, size: 18),
              label: Text(
                sending ? strings.contact.sending : strings.contact.send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessPanel extends StatelessWidget {
  const _SuccessPanel({required this.strings, required this.onReset});

  final AppStrings strings;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      radius: 18,
      glow: true,
      borderColor: AppColors.antiqueGold.withOpacity(0.6),
      backgroundColor: AppColors.antiqueGold.withOpacity(0.08),
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.mark_email_read_outlined,
            size: 38,
            color: AppColors.antiqueGold,
          ),
          const SizedBox(height: 14),
          Text(
            strings.contact.formTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            strings.contact.success,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.edit_outlined, size: 17),
            label: Text(strings.contact.send),
          ),
        ],
      ),
    );
  }
}

class _ContactAside extends StatelessWidget {
  const _ContactAside({required this.strings, required this.onNavigate});

  final AppStrings strings;
  final ValueChanged<AppDestination> onNavigate;

  Future<void> _openMap() async {
    final query = Uri.encodeComponent(SiteContent.address);
    await launchUrl(
      Uri.parse('https://www.google.com/maps/search/?api=1&query=$query'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassPanel(
          radius: 18,
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.contact.findUs,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _InfoRow(
                icon: Icons.location_on_outlined,
                label: strings.contact.addressLabel,
                value: SiteContent.address,
              ),
              const SizedBox(height: 14),
              _InfoRow(
                icon: Icons.mail_outline,
                label: strings.contact.emailLabel,
                value: SiteContent.contactEmail,
                onTap: () => launchUrl(
                  Uri(scheme: 'mailto', path: SiteContent.contactEmail),
                ),
              ),
              const SizedBox(height: 14),
              _InfoRow(
                icon: Icons.schedule,
                label: strings.contact.openingHours,
                value: strings.contact.openingHours,
                showLabel: false,
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _openMap,
                  icon: const Icon(Icons.map_outlined, size: 17),
                  label: Text(strings.contact.openMap),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GlassPanel(
          radius: 18,
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.contact.visitorGuide,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              for (final guide in [
                strings.contact.guide1,
                strings.contact.guide2,
                strings.contact.guide3,
              ]) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: AppColors.antiqueGold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        guide,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.midnightRoyalBlue.withOpacity(0.45),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.antiqueGold.withOpacity(0.22),
                  ),
                ),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      strings.contact.mapNote,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextButton(
                      onPressed: () => onNavigate(AppDestination.activities),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        minimumSize: const Size(0, 30),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(strings.nav.services),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
    this.showLabel = true,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 19, color: AppColors.antiqueGold),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showLabel) ...[
                Text(
                  label.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.warmSand,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 2),
              ],
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: onTap == null
                          ? AppColors.ivoryWhite
                          : AppColors.luminousGold,
                    ),
              ),
            ],
          ),
        ),
      ],
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: content,
        ),
      ),
    );
  }
}
