import 'package:flutter/widgets.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class AppQrCode extends StatelessWidget {
  final String data;
  const AppQrCode(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return PrettyQrView(
      qrImage: QrImage(
        QrCode.fromData(
          data: data,
          errorCorrectLevel: QrErrorCorrectLevel.H,
        ),
      ),
      decoration: const PrettyQrDecoration(
        shape: PrettyQrSmoothSymbol(),
        image: PrettyQrDecorationImage(
          image: AssetImage(AppAssets.dpiIcon),
          position: PrettyQrDecorationImagePosition.embedded,
          scale: 0.25,
        ),
      ),
    );
  }
}
