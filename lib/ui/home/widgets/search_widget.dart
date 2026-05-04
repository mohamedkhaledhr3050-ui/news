import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/core/resources/assets_manager.dart';
import 'package:news/core/resources/strings_manager.dart';

class SearchWidget extends StatelessWidget {
  final void Function()? onClose;
  final void Function(String)?onChanged;
   const SearchWidget({super.key, required this.onClose, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62.h,

      child: TextField(
        onChanged: onChanged,
        style: TextStyle(),
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          prefixIcon: Padding(
            padding: REdgeInsets.only(left: 16),
            child: SvgPicture.asset(AssetsManager.search),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 36.w,
            minHeight: 36.h,
            maxWidth: 36.w,
            maxHeight: 36.h,
          ),
          hintText: StringsManager.search,
          hintStyle: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(fontSize: 20.sp),
          suffixIcon: IconButton(
            icon: SvgPicture.asset(AssetsManager.x, width: 24.w, height: 24.h,),
            onPressed: onClose,
          ),
          suffixIconConstraints: BoxConstraints(
            maxHeight: 33.h,
            maxWidth: 33.w,
            minHeight: 33.h,
            minWidth: 33.w
          )
        ),
      ),
    );
  }
}
