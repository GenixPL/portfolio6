import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/widgets/_widgets.dart';

class LogoWithLink extends StatelessWidget {
  const LogoWithLink({
    super.key,
    required this.onTap,
    required this.text,
    required this.logo,
  });

  LogoWithLink.android({
    super.key,
    required this.onTap,
    required this.text,
  }) : logo = Logo.android(
         onTap: onTap,
       );

  LogoWithLink.web({
    super.key,
    required this.onTap,
    required this.text,
  }) : logo = Logo.web(
         onTap: onTap,
       );

  final VoidCallback? onTap;
  final String text;
  final Widget logo;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Logo(
          onTap: onTap,
          child: logo,
        ),
        const Gap(8),
        Flexible(
          child: GenGestureDetector.base(
            onTap: onTap,
            child: SelectionContainer.disabled(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: onTap != null
                    ? const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.blue,
                      )
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
