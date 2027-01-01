import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget svgIcon(String path, {double size = 24, Color? color}) =>
    SvgPicture.asset(path, width: size, height: size, color: color,);

String backChevron(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl
        ? 'assets/ui/chevron-right.svg'
        : 'assets/ui/chevron-left.svg';

String forwardChevron(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl
        ? 'assets/ui/chevron-left.svg'
        : 'assets/ui/chevron-right.svg';
