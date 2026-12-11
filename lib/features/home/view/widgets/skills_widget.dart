import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/exports.dart';

class SkillsWidget extends StatelessWidget {
  const SkillsWidget({super.key});

  static const _sections = <({
    String index,
    String title,
    List<_SkillData> skills,
  })>[
    (
      index: '01',
      title: 'Core Stack',
      skills: [
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/flutter.png',
          title: 'Flutter',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/dart.png',
          title: 'Dart',
          isSvg: false,
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/color/144/java-coffee-cup-logo--v1.png',
          title: 'Java',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/spring-logo.png',
          title: 'Spring Boot',
          isSvg: false,
        ),
      ],
    ),
    (
      index: '02',
      title: 'State Management',
      skills: [
        _SkillData(
          iconPath:
              'https://raw.githubusercontent.com/felangel/bloc/master/extensions/intellij/intellij_generator_plugin/src/main/resources/META-INF/pluginIcon.svg',
          title: 'BLoC',
        ),
        _SkillData(
          iconPath: 'assets/getx.png',
          title: 'GetX',
          isSvg: false,
          isLink: false,
          isAsset: true,
        ),
        _SkillData(
          iconPath: 'assets/provider.png',
          title: 'Provider',
          isSvg: false,
          isLink: false,
          isAsset: true,
          tintInDark: true,
        ),
      ],
    ),
    (
      index: '03',
      title: 'Backend & Data',
      skills: [
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/postgreesql.png',
          title: 'PostgreSQL',
          isSvg: false,
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/color/144/google-firebase-console.png',
          title: 'Firebase',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://socket.io/images/logo-dark.svg',
          title: 'Socket.IO',
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/external-tal-revivo-color-tal-revivo/96/external-postman-is-the-only-complete-api-development-environment-logo-color-tal-revivo.png',
          title: 'REST / Postman',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/96/database.png',
          title: 'SQLite',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'assets/hive.png',
          title: 'Hive',
          isSvg: false,
          isLink: false,
          isAsset: true,
        ),
      ],
    ),
    (
      index: '04',
      title: 'Platforms & Stores',
      skills: [
        _SkillData(
          iconPath:
              'https://img.icons8.com/external-those-icons-flat-those-icons/96/external-Android-logos-and-brands-those-icons-flat-those-icons.png',
          title: 'Android',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/ios-filled/100/ios-logo.png',
          title: 'iOS',
          isSvg: false,
          tintInDark: true,
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/fluency/96/google-play-store-new.png',
          title: 'Play Store',
          isSvg: false,
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/fluency/144/apple-app-store.png',
          title: 'App Store',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/internet--v1.png',
          title: 'Flutter Web',
          isSvg: false,
        ),
      ],
    ),
    (
      index: '05',
      title: 'Tools & Workflow',
      skills: [
        _SkillData(
          iconPath:
              'https://img.icons8.com/external-those-icons-flat-those-icons/96/external-Git-Logo-social-media-those-icons-flat-those-icons.png',
          title: 'Git',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/3d-fluency/94/github.png',
          title: 'GitHub',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/gitlab.png',
          title: 'GitLab',
          isSvg: false,
        ),
        _SkillData(
          iconPath:
              'https://dam-cdn.atl.orangelogic.com/AssetLink/np0j8d765ebc4a778s3tdr6bc7avc301/fl_keep_metadata/logo-light_Bitbucket_mark-tile_inverse_RGB.svg',
          title: 'Bitbucket',
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/color/144/visual-studio-code-2019.png',
          title: 'VS Code',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/cursor-ai.png',
          title: 'Cursor',
          isSvg: false,
        ),
        _SkillData(
          iconPath: '',
          title: 'Antigravity',
          isSvg: false,
          isLink: false,
          customIcon: _AntigravityMark(),
        ),
        _SkillData(
          iconPath:
              'https://img.icons8.com/color/144/android-studio--v2.png',
          title: 'Android Studio',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/xcode.png',
          title: 'Xcode',
          isSvg: false,
        ),
      ],
    ),
    (
      index: '06',
      title: 'Environments',
      skills: [
        _SkillData(
          iconPath:
              'https://img.icons8.com/external-those-icons-flat-those-icons/96/external-Linux-logos-and-brands-those-icons-flat-those-icons.png',
          title: 'Linux',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/144/mac-os-logo.png',
          title: 'macOS',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/fluency/144/windows-11.png',
          title: 'Windows',
          isSvg: false,
        ),
        _SkillData(
          iconPath: 'https://img.icons8.com/color/96/ubuntu--v1.png',
          title: 'Ubuntu',
          isSvg: false,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppSpacing.sm;
        final columns = constraints.maxWidth >= 960
            ? 3
            : constraints.maxWidth >= 600
                ? 2
                : 1;
        final rows = <Widget>[];
        for (var i = 0; i < _sections.length; i += columns) {
          final slice = _sections.sublist(
            i,
            (i + columns).clamp(0, _sections.length),
          );
          rows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var j = 0; j < columns; j++) ...[
                  if (j > 0) const SizedBox(width: gap),
                  Expanded(
                    child: j < slice.length
                        ? RevealOnScroll(
                            delay: Duration(milliseconds: (i + j) * 65),
                            offsetY: 18,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: columns > 1 ? 188 : 0,
                              ),
                              child: _SkillBentoCard(
                                index: slice[j].index,
                                title: slice[j].title,
                                skills: slice[j].skills,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          );
        }

        return Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: gap),
              rows[i],
            ],
          ],
        );
      },
    );
  }
}

class _SkillBentoCard extends StatelessWidget {
  const _SkillBentoCard({
    required this.index,
    required this.title,
    required this.skills,
  });

  final String index;
  final String title;
  final List<_SkillData> skills;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GlassCardWidget(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                index,
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: colors.accent,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 14.5,
                        color: colors.textPrimary,
                      ),
                ),
              ),
              Text(
                '${skills.length}',
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 11,
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in skills)
                SkillCartWidget(
                  iconPath: skill.iconPath,
                  title: skill.title,
                  isSvg: skill.isSvg,
                  isLink: skill.isLink,
                  isAsset: skill.isAsset,
                  tintInDark: skill.tintInDark,
                  customIcon: skill.customIcon,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SkillData {
  const _SkillData({
    required this.iconPath,
    required this.title,
    this.isSvg = true,
    this.isLink = true,
    this.isAsset = false,
    this.tintInDark = false,
    this.customIcon,
  });

  final String iconPath;
  final String title;
  final bool isSvg;
  final bool isLink;
  final bool isAsset;
  final bool tintInDark;
  final Widget? customIcon;
}

class _AntigravityMark extends StatelessWidget {
  const _AntigravityMark();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _AntigravityMarkPainter(),
    );
  }
}

class _AntigravityMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF4285F4),
        Color(0xFF34A853),
        Color(0xFFFBBC05),
        Color(0xFFEA4335),
      ],
    ).createShader(rect);

    final stroke = Paint()
      ..shader = gradient
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.18, size.height * 0.84)
      ..quadraticBezierTo(
        size.width * 0.48,
        size.height * 0.04,
        size.width * 0.50,
        size.height * 0.14,
      )
      ..quadraticBezierTo(
        size.width * 0.52,
        size.height * 0.04,
        size.width * 0.82,
        size.height * 0.84,
      );

    canvas.drawPath(path, stroke);

    final arc = Path()
      ..moveTo(size.width * 0.30, size.height * 0.62)
      ..quadraticBezierTo(
        size.width * 0.50,
        size.height * 0.44,
        size.width * 0.70,
        size.height * 0.62,
      );

    canvas.drawPath(arc, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
