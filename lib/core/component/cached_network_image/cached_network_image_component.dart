import 'package:cached_network_image/cached_network_image.dart';
import 'package:notice_101_app/core/component/custom_container/custom_container_component.dart';
import 'package:notice_101_app/core/component/custom_loader/custom_loader_component.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/core/helper/extension/theme_extension.dart';

class CachedNetworkImageComponent extends StatelessWidget {
  const CachedNetworkImageComponent({
    required this.imageUrl,
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => CustomContainerComponent(
          width: width,
          height: height,
          backgroundColor: context.colors.tabBackGroundColor,
          alignment: Alignment.center,
          child: CustomLoaderComponent(size: 28.w),
        ),
        errorWidget: (context, url, error) => CustomContainerComponent(
          width: width,
          height: height,
          backgroundColor: context.colors.tabBackGroundColor,
          alignment: Alignment.center,
          child: SvgPicture.asset("Assets.image.errorImage"),
          // child: Icon(
          //   Icons.image_not_supported_outlined,
          //   size: 34.w,
          //   color: context.colors.textSecondaryColor,
          // ),
        ),
      ),
    );
  }
}
