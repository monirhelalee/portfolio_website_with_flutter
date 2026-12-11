import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialChannel {
  const SocialChannel({
    required this.name,
    required this.handle,
    required this.url,
    required this.icon,
    this.isEmail = false,
  });

  final String name;
  final String handle;
  final String url;
  final IconData icon;
  final bool isEmail;
}

class SocialMediaWidget extends StatelessWidget {
  const SocialMediaWidget({super.key, this.compact = false});

  final bool compact;

  static const channels = <SocialChannel>[
    SocialChannel(
      name: 'GitHub',
      handle: '@monirhelalee',
      url: 'https://github.com/monirhelalee',
      icon: Icons.code_rounded,
    ),
    SocialChannel(
      name: 'LinkedIn',
      handle: 'in/helalee',
      url: 'https://www.linkedin.com/in/helalee/',
      icon: Icons.business_center_outlined,
    ),
    SocialChannel(
      name: 'Email',
      handle: Constant.contactEmail,
      url: 'mailto:${Constant.contactEmail}',
      icon: Icons.mail_outline_rounded,
      isEmail: true,
    ),
    SocialChannel(
      name: 'WhatsApp',
      handle: Constant.whatsappNumber,
      url: 'https://wa.me/${Constant.whatsappNumber}',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    SocialChannel(
      name: 'X / Twitter',
      handle: '@MonirHelale',
      url: 'https://twitter.com/MonirHelale',
      icon: Icons.alternate_email_rounded,
    ),
    SocialChannel(
      name: 'Facebook',
      handle: 'm.h.helalee',
      url: 'https://www.facebook.com/m.h.helalee',
      icon: Icons.public_rounded,
    ),
    SocialChannel(
      name: 'Instagram',
      handle: '@m.h.helalee',
      url: 'https://www.instagram.com/m.h.helalee/',
      icon: Icons.camera_alt_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final visibleChannels = compact ? channels.take(5).toList() : channels;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final channel in visibleChannels)
          _SocialChip(
            channel: channel,
            onTap: () => launchChannel(channel),
          ),
      ],
    );
  }

  static Future<void> launchChannel(SocialChannel channel) async {
    final uri = channel.isEmail
        ? Uri(scheme: 'mailto', path: Constant.contactEmail)
        : Uri.parse(channel.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _SocialChip extends StatefulWidget {
  const _SocialChip({required this.channel, required this.onTap});

  final SocialChannel channel;
  final VoidCallback onTap;

  @override
  State<_SocialChip> createState() => _SocialChipState();
}

class _SocialChipState extends State<_SocialChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: _hovered ? colors.surfaceElevated : colors.background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _hovered ? colors.borderStrong : colors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.channel.icon,
                size: 14,
                color: _hovered ? colors.accent : colors.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                widget.channel.name,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color:
                          _hovered ? colors.textPrimary : colors.textSecondary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
