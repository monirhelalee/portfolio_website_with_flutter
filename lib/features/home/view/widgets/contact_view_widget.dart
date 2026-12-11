import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/social_media_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactViewWidget extends StatefulWidget {
  const ContactViewWidget({super.key});

  @override
  State<ContactViewWidget> createState() => _ContactViewWidgetState();
}

class _ContactViewWidgetState extends State<ContactViewWidget> {
  bool _copied = false;

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: Constant.contactEmail));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _copied = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = AppSpacing.sectionPadding(width);
    final isWide = Responsive.isDesktop(context) || Responsive.isTablet(context);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      color: colors.backgroundSubtle,
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth(width)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeaderWidget(
                eyebrow: '04 / Contact',
                title: "Let's build something together.",
                subtitle:
                    'Open to full-time senior engineering roles, select freelance builds, and technical collaborations.',
              ),
              const SizedBox(height: AppSpacing.lg),
              if (isWide)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 7,
                        child: RevealOnScroll(
                          offsetY: 20,
                          child: _buildMainContactCard(context),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      const Expanded(
                        flex: 5,
                        child: RevealOnScroll(
                          delay: Duration(milliseconds: 110),
                          offsetY: 20,
                          child: _DirectChannelsCard(),
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                RevealOnScroll(child: _buildMainContactCard(context)),
                const SizedBox(height: AppSpacing.sm),
                const RevealOnScroll(
                  delay: Duration(milliseconds: 90),
                  child: _DirectChannelsCard(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContactCard(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return GlassCardWidget(
      padding: EdgeInsets.all(isMobile ? 22 : 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: colors.statusGreen.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'TYPICALLY REPLIES WITHIN 24 HOURS',
              style: AppTheme.monoStyle(
                context,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
                color: colors.statusGreen,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Have a mobile app, backend system, or engineering role in mind?',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: isMobile ? 22 : 28,
                  color: colors.textPrimary,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            'Whether you need a Flutter specialist to ship an iOS & Android product or a Java & Spring Boot developer to build backend APIs, feel free to reach out directly.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colors.textSecondary,
                ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.mail_outline_rounded,
                  size: 18,
                  color: colors.accent,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SelectableText(
                    Constant.contactEmail,
                    style: AppTheme.monoStyle(
                      context,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: _copyEmail,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _copied
                          ? colors.statusGreen.withValues(alpha: 0.14)
                          : colors.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _copied
                            ? colors.statusGreen.withValues(alpha: 0.4)
                            : colors.border,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _copied
                              ? Icons.check_rounded
                              : Icons.copy_rounded,
                          size: 14,
                          color: _copied
                              ? colors.statusGreen
                              : colors.textSecondary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _copied ? 'Copied' : 'Copy',
                          style: AppTheme.monoStyle(
                            context,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _copied
                                ? colors.statusGreen
                                : colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: _launchEmail,
                icon: const Icon(Icons.send_rounded, size: 16),
                label: const Text('Send Email'),
              ),
              OutlinedButton.icon(
                onPressed: _launchWhatsApp,
                icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
                label: const Text('WhatsApp'),
              ),
              OutlinedButton.icon(
                onPressed: _openResume,
                icon: const Icon(Icons.description_outlined, size: 16),
                label: const Text('Resume'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _launchEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: Constant.contactEmail,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchWhatsApp() async {
    final uri = Uri.parse('https://wa.me/${Constant.whatsappNumber}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openResume() async {
    final uri = Uri.parse(Constant.resumeDownloadLink);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _DirectChannelsCard extends StatelessWidget {
  const _DirectChannelsCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GlassCardWidget(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DIRECT CHANNELS',
            style: AppTheme.monoStyle(
              context,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: colors.textMuted,
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < SocialMediaWidget.channels.length; i++) ...[
            if (i > 0) Divider(color: colors.border),
            _ChannelRow(channel: SocialMediaWidget.channels[i]),
          ],
        ],
      ),
    );
  }
}

class _ChannelRow extends StatefulWidget {
  const _ChannelRow({required this.channel});

  final SocialChannel channel;

  @override
  State<_ChannelRow> createState() => _ChannelRowState();
}

class _ChannelRowState extends State<_ChannelRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => SocialMediaWidget.launchChannel(widget.channel),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
          decoration: BoxDecoration(
            color: _hovered ? colors.background : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                widget.channel.icon,
                size: 17,
                color: _hovered ? colors.accent : colors.textMuted,
              ),
              const SizedBox(width: 12),
              Text(
                widget.channel.name,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 13.5,
                      color: colors.textPrimary,
                    ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.channel.handle,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 11.5,
                    letterSpacing: 0.1,
                    color: colors.textMuted,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOutCubic,
                transform: Matrix4.translationValues(
                  _hovered ? 2 : 0,
                  _hovered ? -2 : 0,
                  0,
                ),
                child: Icon(
                  Icons.north_east_rounded,
                  size: 14,
                  color: _hovered ? colors.accent : colors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
