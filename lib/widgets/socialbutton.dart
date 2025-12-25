import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:task_wan_project/Color/app_colors.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.name,
    required this.icon,
    this.appleLogo = false,
  });

  final String name;
  final String icon;
  final bool appleLogo;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
          side: const BorderSide(
            width: 0.1,
            color: Colors.white,
            style: BorderStyle.solid,
          ),
        ),
        backgroundColor: AppColors.kSecondary,
        padding: EdgeInsets.all(MediaQuery.of(context).size.width / 30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          appleLogo
              ? SvgPicture.asset(
                  icon,
                  height: 30.0,
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                )
              : SvgPicture.asset(icon, height: 30.0),
          const SizedBox(width: 16.0),
          Text(
            name,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 16.0,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}