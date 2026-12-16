import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The drawing language of this app: navy ink outlines, one tinted fill, one
/// copper accent, rounded ends. Every picture is drawn in code from the same
/// few rules, so the covers, the scenes and the step pictures read as one set.
/// Pictures are mirrored in right-to-left layouts.
class Pal {
  Pal._();
  static const Color navy = Color(0xFF1B2A4A);
  static const Color copper = Color(0xFFC87941);
  static const Color paper = Color(0xFFFBF7F0);
  static const Color sheet = Color(0xFFFFFDF8);
  static const Color line = Color(0xFFD9CDB8);
  static const Color muted = Color(0xFF6B6255);
  static const Color deep = Color(0xFF111B33);
}

/// A colour family for one group of content.
class Tint {
  const Tint(this.base, this.soft);
  final Color base;
  final Color soft;
}

const Map<String, Tint> _tints = {
  // contract groups
  'project': Tint(Color(0xFFC87941), Color(0xFFF7E4D2)),
  'ongoing': Tint(Color(0xFF2F6F73), Color(0xFFD9EAE8)),
  'special': Tint(Color(0xFF7A4A6B), Color(0xFFEBDCE6)),
  // clause groups
  'payment': Tint(Color(0xFFB8892B), Color(0xFFF6E8C4)),
  'scope': Tint(Color(0xFF3B5F8F), Color(0xFFDCE6F3)),
  'ip': Tint(Color(0xFF7A4A6B), Color(0xFFEBDCE6)),
  'confidential': Tint(Color(0xFF4A5568), Color(0xFFE1E5EB)),
  'ending': Tint(Color(0xFFB4533C), Color(0xFFF6DDD5)),
  'risk': Tint(Color(0xFFA86A1E), Color(0xFFF4E2C6)),
  'relation': Tint(Color(0xFF2F6F73), Color(0xFFD9EAE8)),
  'law': Tint(Color(0xFF5E6B2F), Color(0xFFE6EBCF)),
  // letter groups
  'money': Tint(Color(0xFFB8892B), Color(0xFFF6E8C4)),
  'scope2': Tint(Color(0xFF3B5F8F), Color(0xFFDCE6F3)),
  'relation2': Tint(Color(0xFF2F6F73), Color(0xFFD9EAE8)),
};

Tint tintFor(String groupId) =>
    _tints[groupId] ?? const Tint(Pal.copper, Color(0xFFF7E4D2));

enum Motif {
  contract,
  coin,
  calendar,
  lock,
  clock,
  pen,
  browser,
  quill,
  camera,
  chat,
  link,
  swap,
  code,
  wrench,
  translate,
  headset,
  target,
  mic,
  megaphone,
  key,
  stack,
  clipboard,
  hourglass,
  door,
  tag,
  shield,
  scales,
  frame,
  copyright,
  eyeOff,
  people,
  mail,
  stairs,
  calc,
  pie,
  cancel,
  checklist,
  bookmark,
  seal,
  gear,
  bell,
  flag,
  pencil,
  book,
}

const Map<String, Motif> _templateMotifs = {
  'fixed-fee-project': Motif.coin,
  'retainer-monthly': Motif.calendar,
  'nda-mutual': Motif.lock,
  'hourly-consulting': Motif.clock,
  'design-services': Motif.pen,
  'web-development': Motif.browser,
  'content-writing': Motif.quill,
  'photo-video': Motif.camera,
  'social-media': Motif.chat,
  'subcontractor': Motif.link,
  'change-order': Motif.swap,
  'software-development': Motif.code,
  'website-maintenance': Motif.wrench,
  'translation-services': Motif.translate,
  'virtual-assistant': Motif.headset,
  'coaching-tutoring': Motif.target,
  'voiceover-audio': Motif.mic,
  'marketing-seo': Motif.megaphone,
  'license-agreement': Motif.key,
  'master-services': Motif.stack,
  'statement-of-work': Motif.clipboard,
  'paid-trial': Motif.hourglass,
  'mutual-termination': Motif.door,
  'quote-acceptance': Motif.tag,
};

Motif motifForTemplate(String id) => _templateMotifs[id] ?? Motif.contract;

const Map<String, List<Motif>> _groupMotifs = {
  'payment': [Motif.coin, Motif.calendar, Motif.tag, Motif.calc],
  'scope': [Motif.frame, Motif.checklist, Motif.swap, Motif.pencil],
  'ip': [Motif.copyright, Motif.key, Motif.bookmark, Motif.stack],
  'confidential': [Motif.lock, Motif.eyeOff, Motif.shield],
  'ending': [Motif.door, Motif.flag, Motif.cancel, Motif.hourglass],
  'risk': [Motif.shield, Motif.scales, Motif.bell],
  'relation': [Motif.people, Motif.clock, Motif.link],
  'law': [Motif.scales, Motif.book, Motif.seal, Motif.mail],
  'money': [Motif.coin, Motif.bell, Motif.calendar],
  'scope2': [Motif.frame, Motif.swap, Motif.pencil],
  'relation2': [Motif.chat, Motif.people, Motif.mail],
};

Motif motifForGroup(String groupId, [int index = 0]) {
  final list = _groupMotifs[groupId];
  if (list == null) return Motif.contract;
  return list[index % list.length];
}

/// A picture of one idea, drawn at [size] in the house style.
class MotifArt extends StatelessWidget {
  const MotifArt(
    this.motif, {
    super.key,
    this.size = 96,
    this.ink = Pal.navy,
    this.accent = Pal.copper,
    this.fill,
  });

  final Motif motif;
  final double size;
  final Color ink;
  final Color accent;
  final Color? fill;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MotifPainter(motif, ink, accent, fill ?? accent, rtl),
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  _MotifPainter(this.motif, this.ink, this.accent, this.fillColor, this.rtl);

  final Motif motif;
  final Color ink;
  final Color accent;
  final Color fillColor;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    canvas.save();
    if (rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    paintMotif(canvas, s, motif, ink, accent, fillColor);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MotifPainter old) =>
      old.motif != motif ||
      old.ink != ink ||
      old.accent != accent ||
      old.rtl != rtl;
}

Paint _stroke(Color c, double s, {double w = 0.04}) => Paint()
  ..color = c
  ..style = PaintingStyle.stroke
  ..strokeWidth = s * w
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

Paint _fill(Color c) => Paint()..color = c;

RRect _rr(double s, double l, double t, double w, double h, double r) =>
    RRect.fromRectAndRadius(
      Rect.fromLTWH(s * l, s * t, s * w, s * h),
      Radius.circular(s * r),
    );

/// Draws [motif] into a square of side [s] at the origin.
void paintMotif(
  Canvas c,
  double s,
  Motif m,
  Color ink,
  Color accent,
  Color fillColor,
) {
  final st = _stroke(ink, s);
  final soft = _fill(fillColor.withValues(alpha: 0.2));
  final solid = _fill(accent);
  Offset o(double x, double y) => Offset(s * x, s * y);
  void line(double x1, double y1, double x2, double y2, [Paint? p]) =>
      c.drawLine(o(x1, y1), o(x2, y2), p ?? st);
  void box(
    double l,
    double t,
    double w,
    double h,
    double r, {
    bool filled = true,
  }) {
    final b = _rr(s, l, t, w, h, r);
    if (filled) c.drawRRect(b, soft);
    c.drawRRect(b, st);
  }

  void sheet({
    double l = 0.24,
    double t = 0.14,
    double w = 0.52,
    double h = 0.72,
  }) {
    box(l, t, w, h, 0.06);
  }

  switch (m) {
    case Motif.contract:
      sheet();
      line(0.34, 0.34, 0.66, 0.34);
      line(0.34, 0.46, 0.66, 0.46);
      line(0.34, 0.58, 0.54, 0.58);
      c.drawCircle(o(0.62, 0.72), s * 0.07, solid);
    case Motif.coin:
      c.drawCircle(o(0.5, 0.5), s * 0.34, soft);
      c.drawCircle(o(0.5, 0.5), s * 0.34, st);
      c.drawCircle(o(0.5, 0.5), s * 0.23, _stroke(ink, s, w: 0.025));
      final p = Path()
        ..moveTo(s * 0.57, s * 0.4)
        ..quadraticBezierTo(s * 0.5, s * 0.33, s * 0.43, s * 0.4)
        ..quadraticBezierTo(s * 0.42, s * 0.5, s * 0.5, s * 0.5)
        ..quadraticBezierTo(s * 0.58, s * 0.5, s * 0.57, s * 0.6)
        ..quadraticBezierTo(s * 0.5, s * 0.67, s * 0.43, s * 0.6);
      c.drawPath(p, _stroke(accent, s, w: 0.05));
      line(0.5, 0.29, 0.5, 0.33);
      line(0.5, 0.67, 0.5, 0.71);
    case Motif.calendar:
      box(0.18, 0.22, 0.64, 0.6, 0.07);
      c.drawRRect(_rr(s, 0.18, 0.22, 0.64, 0.17, 0.07), solid);
      line(0.34, 0.14, 0.34, 0.28);
      line(0.66, 0.14, 0.66, 0.28);
      for (var r = 0; r < 2; r++) {
        for (var q = 0; q < 3; q++) {
          c.drawCircle(
            o(0.32 + q * 0.18, 0.54 + r * 0.14),
            s * 0.028,
            _fill(ink),
          );
        }
      }
    case Motif.lock:
      final arch = Path()
        ..moveTo(s * 0.34, s * 0.46)
        ..lineTo(s * 0.34, s * 0.34)
        ..arcToPoint(o(0.66, 0.34), radius: Radius.circular(s * 0.16))
        ..lineTo(s * 0.66, s * 0.46);
      c.drawPath(arch, st);
      box(0.24, 0.45, 0.52, 0.4, 0.07);
      c.drawCircle(o(0.5, 0.62), s * 0.05, solid);
      line(0.5, 0.64, 0.5, 0.72);
    case Motif.clock:
      c.drawCircle(o(0.5, 0.5), s * 0.34, soft);
      c.drawCircle(o(0.5, 0.5), s * 0.34, st);
      line(0.5, 0.5, 0.5, 0.29);
      line(0.5, 0.5, 0.66, 0.58, _stroke(accent, s, w: 0.05));
      c.drawCircle(o(0.5, 0.5), s * 0.03, _fill(ink));
      line(0.5, 0.14, 0.5, 0.18);
    case Motif.pen:
      final nib = Path()
        ..moveTo(s * 0.5, s * 0.84)
        ..lineTo(s * 0.34, s * 0.52)
        ..quadraticBezierTo(s * 0.5, s * 0.36, s * 0.66, s * 0.52)
        ..close();
      c.drawPath(nib, soft);
      c.drawPath(nib, st);
      line(0.5, 0.84, 0.5, 0.58);
      c.drawCircle(o(0.5, 0.56), s * 0.04, solid);
      box(0.4, 0.16, 0.2, 0.2, 0.04);
    case Motif.browser:
      box(0.14, 0.2, 0.72, 0.6, 0.07);
      line(0.14, 0.34, 0.86, 0.34);
      for (var i = 0; i < 3; i++) {
        c.drawCircle(
          o(0.23 + i * 0.07, 0.27),
          s * 0.02,
          i == 0 ? solid : _fill(ink),
        );
      }
      box(0.22, 0.42, 0.24, 0.28, 0.03, filled: false);
      line(0.54, 0.46, 0.78, 0.46);
      line(0.54, 0.56, 0.74, 0.56);
      line(0.54, 0.66, 0.7, 0.66);
    case Motif.quill:
      final feather = Path()
        ..moveTo(s * 0.26, s * 0.84)
        ..quadraticBezierTo(s * 0.22, s * 0.4, s * 0.74, s * 0.16)
        ..quadraticBezierTo(s * 0.8, s * 0.5, s * 0.4, s * 0.7)
        ..close();
      c.drawPath(feather, soft);
      c.drawPath(feather, st);
      line(0.26, 0.84, 0.58, 0.4, _stroke(accent, s, w: 0.03));
      line(0.3, 0.86, 0.5, 0.86);
    case Motif.camera:
      box(0.14, 0.32, 0.72, 0.46, 0.08);
      box(0.34, 0.22, 0.22, 0.12, 0.03, filled: false);
      c.drawCircle(
        o(0.5, 0.55),
        s * 0.14,
        _fill(Colors.white.withValues(alpha: 0.7)),
      );
      c.drawCircle(o(0.5, 0.55), s * 0.14, st);
      c.drawCircle(o(0.5, 0.55), s * 0.06, solid);
      c.drawCircle(o(0.76, 0.42), s * 0.018, _fill(ink));
    case Motif.chat:
      final b1 = Path()
        ..addRRect(_rr(s, 0.14, 0.2, 0.5, 0.34, 0.08))
        ..moveTo(s * 0.24, s * 0.54)
        ..lineTo(s * 0.22, s * 0.66)
        ..lineTo(s * 0.36, s * 0.54);
      c.drawPath(b1, soft);
      c.drawPath(b1, st);
      final b2 = Path()
        ..addRRect(_rr(s, 0.38, 0.42, 0.48, 0.32, 0.08))
        ..moveTo(s * 0.76, s * 0.74)
        ..lineTo(s * 0.8, s * 0.84)
        ..lineTo(s * 0.64, s * 0.74);
      c.drawPath(b2, solid);
      c.drawPath(b2, st);
      line(0.24, 0.32, 0.5, 0.32);
      line(0.24, 0.42, 0.42, 0.42);
    case Motif.link:
      box(0.1, 0.38, 0.4, 0.24, 0.12);
      box(0.5, 0.38, 0.4, 0.24, 0.12);
      line(0.4, 0.5, 0.6, 0.5, _stroke(accent, s, w: 0.06));
      c.drawCircle(o(0.5, 0.5), s * 0.03, _fill(ink));
    case Motif.swap:
      line(0.2, 0.36, 0.8, 0.36);
      line(0.8, 0.36, 0.68, 0.24);
      line(0.8, 0.36, 0.68, 0.48);
      line(0.8, 0.64, 0.2, 0.64, _stroke(accent, s, w: 0.05));
      line(0.2, 0.64, 0.32, 0.52, _stroke(accent, s, w: 0.05));
      line(0.2, 0.64, 0.32, 0.76, _stroke(accent, s, w: 0.05));
    case Motif.code:
      box(0.12, 0.22, 0.76, 0.56, 0.08);
      line(0.34, 0.38, 0.24, 0.5);
      line(0.24, 0.5, 0.34, 0.62);
      line(0.66, 0.38, 0.76, 0.5);
      line(0.76, 0.5, 0.66, 0.62);
      line(0.54, 0.35, 0.46, 0.65, _stroke(accent, s, w: 0.05));
    case Motif.wrench:
      final w = Path()
        ..moveTo(s * 0.7, s * 0.2)
        ..arcToPoint(o(0.78, 0.38), radius: Radius.circular(s * 0.12))
        ..lineTo(s * 0.34, s * 0.82)
        ..lineTo(s * 0.18, s * 0.66)
        ..lineTo(s * 0.62, s * 0.22)
        ..close();
      c.drawPath(w, soft);
      c.drawPath(w, st);
      c.drawCircle(o(0.26, 0.74), s * 0.03, solid);
    case Motif.translate:
      box(0.12, 0.18, 0.44, 0.36, 0.07);
      line(0.22, 0.32, 0.46, 0.32);
      line(0.34, 0.26, 0.34, 0.32);
      line(0.28, 0.42, 0.42, 0.34);
      c.drawRRect(_rr(s, 0.44, 0.44, 0.44, 0.38, 0.07), solid);
      c.drawRRect(_rr(s, 0.44, 0.44, 0.44, 0.38, 0.07), st);
      line(0.56, 0.72, 0.66, 0.5, _stroke(Colors.white, s, w: 0.04));
      line(0.66, 0.5, 0.76, 0.72, _stroke(Colors.white, s, w: 0.04));
      line(0.6, 0.64, 0.72, 0.64, _stroke(Colors.white, s, w: 0.03));
    case Motif.headset:
      final arc = Path()
        ..moveTo(s * 0.22, s * 0.56)
        ..arcToPoint(o(0.78, 0.56), radius: Radius.circular(s * 0.28));
      c.drawPath(arc, st);
      box(0.16, 0.5, 0.14, 0.24, 0.05);
      box(0.7, 0.5, 0.14, 0.24, 0.05);
      final mic = Path()
        ..moveTo(s * 0.77, s * 0.74)
        ..quadraticBezierTo(s * 0.74, s * 0.86, s * 0.54, s * 0.86);
      c.drawPath(mic, st);
      c.drawCircle(o(0.5, 0.86), s * 0.035, solid);
    case Motif.target:
      c.drawCircle(o(0.5, 0.5), s * 0.34, soft);
      c.drawCircle(o(0.5, 0.5), s * 0.34, st);
      c.drawCircle(o(0.5, 0.5), s * 0.2, st);
      c.drawCircle(o(0.5, 0.5), s * 0.07, solid);
      line(0.5, 0.5, 0.82, 0.18, _stroke(accent, s, w: 0.04));
      line(0.82, 0.18, 0.82, 0.28);
      line(0.82, 0.18, 0.72, 0.18);
    case Motif.mic:
      box(0.38, 0.12, 0.24, 0.42, 0.12);
      final cup = Path()
        ..moveTo(s * 0.28, s * 0.46)
        ..quadraticBezierTo(s * 0.28, s * 0.68, s * 0.5, s * 0.68)
        ..quadraticBezierTo(s * 0.72, s * 0.68, s * 0.72, s * 0.46);
      c.drawPath(cup, st);
      line(0.5, 0.68, 0.5, 0.84);
      line(0.36, 0.84, 0.64, 0.84);
      line(0.44, 0.26, 0.56, 0.26, _stroke(accent, s, w: 0.03));
      line(0.44, 0.34, 0.56, 0.34, _stroke(accent, s, w: 0.03));
    case Motif.megaphone:
      final mp = Path()
        ..moveTo(s * 0.2, s * 0.42)
        ..lineTo(s * 0.56, s * 0.24)
        ..lineTo(s * 0.56, s * 0.76)
        ..lineTo(s * 0.2, s * 0.58)
        ..close();
      c.drawPath(mp, soft);
      c.drawPath(mp, st);
      line(0.28, 0.6, 0.32, 0.8);
      line(0.28, 0.8, 0.4, 0.8);
      line(0.66, 0.4, 0.78, 0.34, _stroke(accent, s, w: 0.04));
      line(0.68, 0.5, 0.84, 0.5, _stroke(accent, s, w: 0.04));
      line(0.66, 0.6, 0.78, 0.66, _stroke(accent, s, w: 0.04));
    case Motif.key:
      c.drawCircle(o(0.32, 0.4), s * 0.18, soft);
      c.drawCircle(o(0.32, 0.4), s * 0.18, st);
      c.drawCircle(o(0.32, 0.4), s * 0.05, solid);
      line(0.46, 0.52, 0.82, 0.82);
      line(0.66, 0.68, 0.58, 0.78);
      line(0.76, 0.76, 0.68, 0.86);
    case Motif.stack:
      box(0.3, 0.14, 0.5, 0.62, 0.05, filled: false);
      box(0.22, 0.2, 0.5, 0.62, 0.05, filled: false);
      box(0.14, 0.26, 0.5, 0.62, 0.05);
      line(0.24, 0.44, 0.54, 0.44);
      line(0.24, 0.56, 0.5, 0.56);
      c.drawCircle(o(0.5, 0.74), s * 0.06, solid);
    case Motif.clipboard:
      box(0.2, 0.18, 0.6, 0.7, 0.06);
      box(0.38, 0.1, 0.24, 0.14, 0.04);
      c.drawRRect(_rr(s, 0.38, 0.1, 0.24, 0.14, 0.04), solid);
      for (var i = 0; i < 3; i++) {
        c.drawCircle(o(0.32, 0.42 + i * 0.16), s * 0.025, _fill(ink));
        line(0.42, 0.42 + i * 0.16, 0.68, 0.42 + i * 0.16);
      }
    case Motif.hourglass:
      final h = Path()
        ..moveTo(s * 0.28, s * 0.16)
        ..lineTo(s * 0.72, s * 0.16)
        ..lineTo(s * 0.54, s * 0.5)
        ..lineTo(s * 0.72, s * 0.84)
        ..lineTo(s * 0.28, s * 0.84)
        ..lineTo(s * 0.46, s * 0.5)
        ..close();
      c.drawPath(h, soft);
      c.drawPath(h, st);
      final sand = Path()
        ..moveTo(s * 0.4, s * 0.78)
        ..lineTo(s * 0.6, s * 0.78)
        ..lineTo(s * 0.5, s * 0.62)
        ..close();
      c.drawPath(sand, solid);
      line(0.5, 0.5, 0.5, 0.62, _stroke(accent, s, w: 0.02));
    case Motif.door:
      box(0.26, 0.14, 0.4, 0.72, 0.04);
      c.drawCircle(o(0.56, 0.52), s * 0.025, solid);
      line(0.7, 0.52, 0.9, 0.52, _stroke(accent, s, w: 0.05));
      line(0.9, 0.52, 0.82, 0.44, _stroke(accent, s, w: 0.05));
      line(0.9, 0.52, 0.82, 0.6, _stroke(accent, s, w: 0.05));
    case Motif.tag:
      final t = Path()
        ..moveTo(s * 0.16, s * 0.18)
        ..lineTo(s * 0.52, s * 0.18)
        ..lineTo(s * 0.86, s * 0.52)
        ..lineTo(s * 0.52, s * 0.86)
        ..lineTo(s * 0.16, s * 0.52)
        ..close();
      c.drawPath(t, soft);
      c.drawPath(t, st);
      c.drawCircle(o(0.32, 0.34), s * 0.05, solid);
      line(0.44, 0.58, 0.62, 0.4);
    case Motif.shield:
      final sh = Path()
        ..moveTo(s * 0.5, s * 0.12)
        ..lineTo(s * 0.8, s * 0.24)
        ..lineTo(s * 0.8, s * 0.5)
        ..quadraticBezierTo(s * 0.8, s * 0.76, s * 0.5, s * 0.88)
        ..quadraticBezierTo(s * 0.2, s * 0.76, s * 0.2, s * 0.5)
        ..lineTo(s * 0.2, s * 0.24)
        ..close();
      c.drawPath(sh, soft);
      c.drawPath(sh, st);
      line(0.38, 0.5, 0.48, 0.6, _stroke(accent, s, w: 0.06));
      line(0.48, 0.6, 0.64, 0.4, _stroke(accent, s, w: 0.06));
    case Motif.scales:
      line(0.5, 0.18, 0.5, 0.8);
      line(0.34, 0.8, 0.66, 0.8);
      line(0.18, 0.3, 0.82, 0.3);
      line(0.18, 0.3, 0.1, 0.56);
      line(0.18, 0.3, 0.26, 0.56);
      line(0.82, 0.3, 0.74, 0.56);
      line(0.82, 0.3, 0.9, 0.56);
      c.drawArc(
        Rect.fromLTWH(s * 0.1, s * 0.44, s * 0.16, s * 0.16),
        0,
        math.pi,
        true,
        solid,
      );
      c.drawArc(
        Rect.fromLTWH(s * 0.74, s * 0.44, s * 0.16, s * 0.16),
        0,
        math.pi,
        true,
        soft,
      );
      c.drawArc(
        Rect.fromLTWH(s * 0.74, s * 0.44, s * 0.16, s * 0.16),
        0,
        math.pi,
        true,
        st,
      );
    case Motif.frame:
      for (final p in const [
        [0.18, 0.18, 1.0, 1.0],
        [0.82, 0.18, -1.0, 1.0],
        [0.18, 0.82, 1.0, -1.0],
        [0.82, 0.82, -1.0, -1.0],
      ]) {
        final path = Path()
          ..moveTo(s * (p[0] + p[2] * 0.16), s * p[1])
          ..lineTo(s * p[0], s * p[1])
          ..lineTo(s * p[0], s * (p[1] + p[3] * 0.16));
        c.drawPath(path, _stroke(ink, s, w: 0.05));
      }
      box(0.34, 0.34, 0.32, 0.32, 0.04);
      c.drawCircle(o(0.5, 0.5), s * 0.04, solid);
    case Motif.copyright:
      c.drawCircle(o(0.5, 0.5), s * 0.34, soft);
      c.drawCircle(o(0.5, 0.5), s * 0.34, st);
      final arc = Path()
        ..moveTo(s * 0.6, s * 0.4)
        ..arcToPoint(
          o(0.6, 0.6),
          radius: Radius.circular(s * 0.13),
          clockwise: false,
        );
      c.drawPath(arc, _stroke(accent, s, w: 0.06));
    case Motif.eyeOff:
      final eye = Path()
        ..moveTo(s * 0.12, s * 0.5)
        ..quadraticBezierTo(s * 0.5, s * 0.16, s * 0.88, s * 0.5)
        ..quadraticBezierTo(s * 0.5, s * 0.84, s * 0.12, s * 0.5);
      c.drawPath(eye, soft);
      c.drawPath(eye, st);
      c.drawCircle(o(0.5, 0.5), s * 0.09, _fill(ink));
      line(0.22, 0.8, 0.78, 0.2, _stroke(accent, s, w: 0.06));
    case Motif.people:
      for (final x in const [0.32, 0.68]) {
        c.drawCircle(o(x, 0.34), s * 0.11, x < 0.5 ? soft : solid);
        c.drawCircle(o(x, 0.34), s * 0.11, st);
        final body = Path()
          ..moveTo(s * (x - 0.17), s * 0.8)
          ..quadraticBezierTo(s * x, s * 0.4, s * (x + 0.17), s * 0.8);
        c.drawPath(body, st);
      }
    case Motif.mail:
      box(0.12, 0.26, 0.76, 0.5, 0.06);
      final flap = Path()
        ..moveTo(s * 0.12, s * 0.32)
        ..lineTo(s * 0.5, s * 0.58)
        ..lineTo(s * 0.88, s * 0.32);
      c.drawPath(flap, st);
      c.drawCircle(o(0.78, 0.3), s * 0.06, solid);
    case Motif.stairs:
      final p = Path()
        ..moveTo(s * 0.12, s * 0.84)
        ..lineTo(s * 0.12, s * 0.66)
        ..lineTo(s * 0.34, s * 0.66)
        ..lineTo(s * 0.34, s * 0.48)
        ..lineTo(s * 0.56, s * 0.48)
        ..lineTo(s * 0.56, s * 0.3)
        ..lineTo(s * 0.78, s * 0.3)
        ..lineTo(s * 0.78, s * 0.84)
        ..close();
      c.drawPath(p, soft);
      c.drawPath(p, st);
      c.drawCircle(o(0.67, 0.18), s * 0.05, solid);
    case Motif.calc:
      box(0.22, 0.12, 0.56, 0.76, 0.07);
      box(0.3, 0.2, 0.4, 0.16, 0.03);
      for (var r = 0; r < 3; r++) {
        for (var q = 0; q < 3; q++) {
          c.drawCircle(
            o(0.34 + q * 0.16, 0.5 + r * 0.14),
            s * 0.028,
            (r == 2 && q == 2) ? solid : _fill(ink),
          );
        }
      }
    case Motif.pie:
      c.drawCircle(o(0.5, 0.5), s * 0.34, soft);
      c.drawArc(
        Rect.fromCircle(center: o(0.5, 0.5), radius: s * 0.34),
        -math.pi / 2,
        math.pi * 1.1,
        true,
        solid,
      );
      c.drawCircle(o(0.5, 0.5), s * 0.34, st);
      line(0.5, 0.5, 0.5, 0.16);
    case Motif.cancel:
      c.drawCircle(o(0.5, 0.5), s * 0.34, soft);
      c.drawCircle(o(0.5, 0.5), s * 0.34, st);
      line(0.36, 0.36, 0.64, 0.64, _stroke(accent, s, w: 0.06));
      line(0.64, 0.36, 0.36, 0.64, _stroke(accent, s, w: 0.06));
    case Motif.checklist:
      box(0.2, 0.14, 0.6, 0.72, 0.06);
      for (var i = 0; i < 3; i++) {
        final y = 0.32 + i * 0.18;
        line(0.28, y, 0.33, y + 0.05, _stroke(accent, s, w: 0.05));
        line(0.33, y + 0.05, 0.4, y - 0.04, _stroke(accent, s, w: 0.05));
        line(0.48, y, 0.7, y);
      }
    case Motif.bookmark:
      final b = Path()
        ..moveTo(s * 0.28, s * 0.14)
        ..lineTo(s * 0.72, s * 0.14)
        ..lineTo(s * 0.72, s * 0.86)
        ..lineTo(s * 0.5, s * 0.68)
        ..lineTo(s * 0.28, s * 0.86)
        ..close();
      c.drawPath(b, soft);
      c.drawPath(b, st);
      c.drawCircle(o(0.5, 0.36), s * 0.06, solid);
    case Motif.seal:
      final ribbon = Path()
        ..moveTo(s * 0.38, s * 0.58)
        ..lineTo(s * 0.3, s * 0.88)
        ..lineTo(s * 0.5, s * 0.78)
        ..lineTo(s * 0.7, s * 0.88)
        ..lineTo(s * 0.62, s * 0.58);
      c.drawPath(ribbon, soft);
      c.drawPath(ribbon, st);
      final star = Path();
      for (var i = 0; i < 24; i++) {
        final a = i * math.pi / 12;
        final r = (i.isEven ? 0.3 : 0.26) * s;
        final pt = Offset(s * 0.5 + r * math.cos(a), s * 0.4 + r * math.sin(a));
        i == 0 ? star.moveTo(pt.dx, pt.dy) : star.lineTo(pt.dx, pt.dy);
      }
      star.close();
      c.drawPath(star, solid);
      c.drawPath(star, st);
      line(0.4, 0.4, 0.47, 0.47, _stroke(Colors.white, s, w: 0.05));
      line(0.47, 0.47, 0.6, 0.32, _stroke(Colors.white, s, w: 0.05));
    case Motif.gear:
      final g = Path();
      for (var i = 0; i < 16; i++) {
        final a = i * math.pi / 8;
        final r = (i % 2 == 0 ? 0.36 : 0.28) * s;
        final pt = Offset(s * 0.5 + r * math.cos(a), s * 0.5 + r * math.sin(a));
        i == 0 ? g.moveTo(pt.dx, pt.dy) : g.lineTo(pt.dx, pt.dy);
      }
      g.close();
      c.drawPath(g, soft);
      c.drawPath(g, st);
      c.drawCircle(o(0.5, 0.5), s * 0.1, solid);
    case Motif.bell:
      final b = Path()
        ..moveTo(s * 0.24, s * 0.7)
        ..quadraticBezierTo(s * 0.3, s * 0.6, s * 0.3, s * 0.42)
        ..quadraticBezierTo(s * 0.3, s * 0.2, s * 0.5, s * 0.2)
        ..quadraticBezierTo(s * 0.7, s * 0.2, s * 0.7, s * 0.42)
        ..quadraticBezierTo(s * 0.7, s * 0.6, s * 0.76, s * 0.7)
        ..close();
      c.drawPath(b, soft);
      c.drawPath(b, st);
      c.drawCircle(o(0.5, 0.8), s * 0.06, solid);
      line(0.5, 0.12, 0.5, 0.2);
    case Motif.flag:
      line(0.28, 0.14, 0.28, 0.88);
      final f = Path()
        ..moveTo(s * 0.28, s * 0.18)
        ..lineTo(s * 0.8, s * 0.18)
        ..lineTo(s * 0.68, s * 0.34)
        ..lineTo(s * 0.8, s * 0.5)
        ..lineTo(s * 0.28, s * 0.5)
        ..close();
      c.drawPath(f, solid);
      c.drawPath(f, st);
    case Motif.pencil:
      final p = Path()
        ..moveTo(s * 0.2, s * 0.8)
        ..lineTo(s * 0.26, s * 0.58)
        ..lineTo(s * 0.68, s * 0.16)
        ..lineTo(s * 0.84, s * 0.32)
        ..lineTo(s * 0.42, s * 0.74)
        ..close();
      c.drawPath(p, soft);
      c.drawPath(p, st);
      line(0.26, 0.58, 0.42, 0.74);
      line(0.6, 0.24, 0.76, 0.4, _stroke(accent, s, w: 0.05));
    case Motif.book:
      final l = Path()
        ..moveTo(s * 0.5, s * 0.26)
        ..quadraticBezierTo(s * 0.3, s * 0.18, s * 0.12, s * 0.24)
        ..lineTo(s * 0.12, s * 0.78)
        ..quadraticBezierTo(s * 0.3, s * 0.72, s * 0.5, s * 0.8)
        ..close();
      final r = Path()
        ..moveTo(s * 0.5, s * 0.26)
        ..quadraticBezierTo(s * 0.7, s * 0.18, s * 0.88, s * 0.24)
        ..lineTo(s * 0.88, s * 0.78)
        ..quadraticBezierTo(s * 0.7, s * 0.72, s * 0.5, s * 0.8)
        ..close();
      c.drawPath(l, soft);
      c.drawPath(r, solid);
      c.drawPath(l, st);
      c.drawPath(r, st);
  }
}

/// A document with a coloured cover and a picture on it: the way every
/// contract, clause and letter is shown in a list.
class DocCover extends StatelessWidget {
  const DocCover({
    super.key,
    required this.motif,
    required this.groupId,
    this.width = 78,
    this.height = 100,
  });

  final Motif motif;
  final String groupId;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final tint = tintFor(groupId);
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _CoverPainter(tint, rtl),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            width * 0.14,
            height * 0.12,
            width * 0.14,
            height * 0.3,
          ),
          child: FittedBox(
            child: MotifArt(motif, size: 100, ink: Pal.navy, accent: tint.base),
          ),
        ),
      ),
    );
  }
}

class _CoverPainter extends CustomPainter {
  _CoverPainter(this.tint, this.rtl);
  final Tint tint;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.save();
    if (rtl) {
      canvas.translate(w, 0);
      canvas.scale(-1, 1);
    }
    final fold = w * 0.24;
    final body = Path()
      ..moveTo(0, h * 0.06)
      ..quadraticBezierTo(0, 0, w * 0.06, 0)
      ..lineTo(w - fold, 0)
      ..lineTo(w, fold)
      ..lineTo(w, h * 0.94)
      ..quadraticBezierTo(w, h, w * 0.94, h)
      ..lineTo(w * 0.06, h)
      ..quadraticBezierTo(0, h, 0, h * 0.94)
      ..close();
    canvas.drawShadow(
      body.shift(const Offset(0, 1)),
      const Color(0x40000000),
      3,
      true,
    );
    canvas.drawPath(body, Paint()..color = tint.soft);
    canvas.drawPath(
      body,
      Paint()
        ..color = Pal.navy
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeJoin = StrokeJoin.round,
    );
    final corner = Path()
      ..moveTo(w - fold, 0)
      ..lineTo(w - fold, fold)
      ..lineTo(w, fold)
      ..close();
    canvas.drawPath(corner, Paint()..color = tint.base.withValues(alpha: 0.35));
    canvas.drawPath(
      corner,
      Paint()
        ..color = Pal.navy
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeJoin = StrokeJoin.round,
    );
    final lp = Paint()
      ..color = Pal.navy.withValues(alpha: 0.45)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final y = h * (0.74 + i * 0.07);
      canvas.drawLine(
        Offset(w * 0.16, y),
        Offset(w * (i == 2 ? 0.5 : 0.8), y),
        lp,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CoverPainter old) => old.tint != tint || old.rtl != rtl;
}

/// The kinds of scene used on headers.
enum Scene {
  contracts,
  clauses,
  letters,
  tools,
  checklist,
  saved,
  ladder,
  settings,
  pro,
  welcome1,
  welcome2,
  welcome3,
}

const Map<Scene, List<Motif>> _sceneMotifs = {
  Scene.contracts: [Motif.contract, Motif.pen, Motif.seal],
  Scene.clauses: [Motif.scales, Motif.shield, Motif.coin],
  Scene.letters: [Motif.mail, Motif.quill, Motif.bell],
  Scene.tools: [Motif.calc, Motif.clock, Motif.pie],
  Scene.checklist: [Motif.checklist, Motif.pencil, Motif.flag],
  Scene.saved: [Motif.bookmark, Motif.contract, Motif.pen],
  Scene.ladder: [Motif.stairs, Motif.calendar, Motif.bell],
  Scene.settings: [Motif.gear, Motif.bell, Motif.key],
  Scene.pro: [Motif.seal, Motif.key, Motif.stack],
  Scene.welcome1: [Motif.contract, Motif.pen, Motif.coin],
  Scene.welcome2: [Motif.shield, Motif.scales, Motif.lock],
  Scene.welcome3: [Motif.mail, Motif.stairs, Motif.seal],
};

/// A wide picture for the top of a screen: a big drawing on a paper sheet,
/// two smaller ones tucked behind, and soft shapes in the group colour.
class SceneArt extends StatelessWidget {
  const SceneArt(
    this.scene, {
    super.key,
    this.height = 168,
    this.tint = const Tint(Pal.copper, Color(0xFFF7E4D2)),
    this.dark = false,
  });

  final Scene scene;
  final double height;
  final Tint tint;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final m = _sceneMotifs[scene]!;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: CustomPaint(
          painter: _ScenePainter(tint, rtl, dark),
          child: LayoutBuilder(
            builder: (context, box) {
              final w = box.maxWidth;
              final big = height * 0.74;
              return Stack(
                children: [
                  PositionedDirectional(
                    end: w * 0.1,
                    top: height * 0.12,
                    child: Transform.rotate(
                      angle: rtl ? 0.06 : -0.06,
                      child: Container(
                        width: big,
                        height: big * 1.1,
                        decoration: BoxDecoration(
                          color: Pal.sheet,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Pal.navy, width: 1.6),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x33000000),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: MotifArt(
                            m[0],
                            size: big,
                            accent: tint.base,
                            ink: Pal.navy,
                          ),
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    end: w * 0.1 + big * 0.84,
                    bottom: height * 0.1,
                    child: Transform.rotate(
                      angle: rtl ? 0.2 : -0.2,
                      child: MotifArt(
                        m[1],
                        size: height * 0.38,
                        ink: dark ? Colors.white : Pal.navy,
                        accent: Pal.copper,
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    end: w * 0.04,
                    bottom: height * 0.06,
                    child: MotifArt(
                      m[2],
                      size: height * 0.34,
                      ink: dark ? Colors.white : Pal.navy,
                      accent: Pal.copper,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ScenePainter extends CustomPainter {
  _ScenePainter(this.tint, this.rtl, this.dark);
  final Tint tint;
  final bool rtl;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.save();
    if (rtl) {
      canvas.translate(w, 0);
      canvas.scale(-1, 1);
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = dark ? Pal.navy : tint.soft,
    );
    final blob = Paint()
      ..color = (dark ? Colors.white : tint.base).withValues(
        alpha: dark ? 0.07 : 0.16,
      );
    canvas.drawCircle(Offset(w * 0.9, h * 0.1), h * 0.7, blob);
    canvas.drawCircle(Offset(w * 0.08, h * 1.0), h * 0.55, blob);
    final dots = Paint()
      ..color = (dark ? Colors.white : Pal.navy).withValues(alpha: 0.14);
    for (var r = 0; r < 4; r++) {
      for (var q = 0; q < 6; q++) {
        canvas.drawCircle(
          Offset(w * 0.06 + q * 12, h * 0.16 + r * 12),
          1.6,
          dots,
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ScenePainter old) =>
      old.tint != tint || old.rtl != rtl || old.dark != dark;
}
