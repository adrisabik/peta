import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:peta_mobile/core/components/app_shimmer.dart';
import 'package:peta_mobile/main.dart';

class AppNetworkImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit? fit;

  const AppNetworkImage(
    this.url, {
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    super.key,
  });

  Widget _buildErrorWidget(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: appColorScheme(context).surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Icon(
          Icons.image_not_supported,
          color: appColorScheme(context).outline,
          size: 24,
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: AppShimmer(
        height,
        width,
        8,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Handle empty or invalid URLs
    if (url.isEmpty) {
      return _buildErrorWidget(context);
    }

    // For now, let's avoid SVG loading entirely to prevent the parsing error
    // If you need SVG support, ensure all SVG files are well-formed
    // if (url.toLowerCase().endsWith('.svg')) {
    //   return SvgPicture.network(
    //     url,
    //     width: width,
    //     height: height,
    //     fit: fit ?? BoxFit.contain,
    //     placeholderBuilder: (context) => _buildLoadingWidget(),
    //     errorBuilder: (context, error, stackTrace) => _buildErrorWidget(context),
    //   );
    // }

    // Handle all images as regular images to avoid SVG parsing errors
    return CachedNetworkImage(
      key: UniqueKey(),
      imageUrl: url,
      errorWidget: (context, url, error) => _buildErrorWidget(context),
      progressIndicatorBuilder: (context, url, progress) => _buildLoadingWidget(),
      fit: fit,
      width: width,
      height: height,
    );
  }
}
