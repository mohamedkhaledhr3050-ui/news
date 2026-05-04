import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/core/providers/theme_provider.dart';
import 'package:news/core/resources/assets_manager.dart';
import 'package:news/core/resources/colors_manager.dart';
import 'package:news/core/resources/strings_manager.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  void Function()onPressed;
  HomeDrawer(this.onPressed,{super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    return Drawer(
      backgroundColor: ColorsManager.primaryLight,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 166.h,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onPrimaryContainer
            ),
            child: Text(StringsManager.appTitle, style: Theme.of(context).textTheme.headlineMedium,),
          ),
          SizedBox(height: 16.h,),
          Padding(
            padding: REdgeInsets.symmetric(
              horizontal: 16
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: onPressed,
                  child: Row(
                    children: [
                      SvgPicture.asset(AssetsManager.homeIcon, height: 24.h, width: 24.w,),
                      SizedBox(width: 8.w,),
                      Text(StringsManager.goToHome, style: Theme.of(context).textTheme.labelMedium,)
                    ],
                  ),
                ),
                Divider(height: 48.h,),
                Row(
                  children: [
                    SvgPicture.asset(AssetsManager.themeIcon, height: 24.h, width: 24.w,),
                    SizedBox(width: 8.w,),
                    Text(StringsManager.theme, style: Theme.of(context).textTheme.labelMedium,)
                  ],
                ),
                SizedBox(height: 8.h,),
                DropdownButtonFormField<String>(
                  key: ValueKey(provider.mode),
                  initialValue: provider.mode == ThemeMode.light? "light" : "dark",
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(
                        color: ColorsManager.secondaryLight
                      )
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(
                            color: ColorsManager.secondaryLight
                        )
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(
                            color: ColorsManager.secondaryLight
                        )
                    ),
                  ),
                  isExpanded: true,
                  dropdownColor: Color(0xff252525),
                  onChanged:(value) {
                    if(value != null){
                      provider.changeTheme(value == "light"? ThemeMode.light : ThemeMode.dark);
                    }
                  } ,
                  items: [
                    DropdownMenuItem(
                      value: "light",
                      child: Text(StringsManager.light, style: Theme.of(context).textTheme.labelMedium,),
                    ),
                    DropdownMenuItem(
                      value: "dark",
                      child: Text(StringsManager.dark, style: Theme.of(context).textTheme.labelMedium,),
                    ),

                  ],
                ),
                Divider(height: 48.h,),
                Row(
                  children: [
                    SvgPicture.asset(AssetsManager.languageIcon, height: 24.h, width: 24.w,),
                    SizedBox(width: 8.w,),
                    Text(StringsManager.language, style: Theme.of(context).textTheme.labelMedium,)
                  ],
                ),
                SizedBox(height: 8.h,),
                DropdownButtonFormField<String>(
                  initialValue: 'english',
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(
                            color: ColorsManager.secondaryLight
                        )
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(
                            color: ColorsManager.secondaryLight
                        )
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(
                            color: ColorsManager.secondaryLight
                        )
                    ),
                  ),
                  isExpanded: true,
                  dropdownColor: Color(0xff252525),
                  onChanged:(value) {} ,
                  items: [
                    DropdownMenuItem(
                      value: "english",
                      child: Text(StringsManager.english, style: Theme.of(context).textTheme.labelMedium,),
                    ),
                    DropdownMenuItem(
                      value: "arabic",
                      child: Text(StringsManager.arabic, style: Theme.of(context).textTheme.labelMedium,),
                    ),

                  ],
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}
