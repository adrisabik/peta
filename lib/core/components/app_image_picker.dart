import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:peta_mobile/main.dart';

class AppImagePicker extends StatefulWidget {
  final String name;
  final XFile? image;
  final Function(XFile?) onTap;
  final double aspectRatio;
  final bool isMandatory;
  final bool isCameraOnly;

  const AppImagePicker(
    this.name,
    this.image,
    this.onTap, {
    this.aspectRatio = 2 / 1.2,
    this.isMandatory = false,
    this.isCameraOnly = false,
    super.key,
  });

  @override
  State<AppImagePicker> createState() => _AppImagePickerState();
}

class _AppImagePickerState extends State<AppImagePicker> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: widget.name,
            style: appTextTheme(context).bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
            children: <TextSpan>[
              widget.isMandatory
                  ? TextSpan(
                      text: ' *',
                      style: appTextTheme(context)
                          .bodySmall
                          ?.copyWith(color: appColorScheme(context).error),
                    )
                  : const TextSpan(text: ''),
            ],
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (bottomSheetContext) {
                return ImagePickerMenu(
                  "Unggah Foto",
                  (type) async {
                    switch (type) {
                      case PhotoSource.camera:
                        await pickDocumentImage(
                          bottomSheetContext,
                          ImageSource.camera,
                        ).then((value) {
                          if (value != null) {
                            setState(() {
                              widget.onTap(value);
                            });
                          }
                        });
                        break;
                      case PhotoSource.gallery:
                        await pickDocumentImage(
                          bottomSheetContext,
                          ImageSource.gallery,
                        ).then((value) {
                          if (value != null) {
                            setState(() {
                              widget.onTap(value);
                            });
                          }
                        });
                        break;
                    }
                  },
                  isCameraOnly: widget.isCameraOnly,
                );
              },
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              border: Border.all(
                color: appColorScheme(context).outlineVariant,
                width: 1,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: AspectRatio(
              aspectRatio: widget.aspectRatio,
              child: widget.image == null
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.upload,
                          size: 24,
                          color: appColorScheme(context).primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Unggah Foto',
                          textAlign: TextAlign.start,
                          style: appTextTheme(context).bodyMedium?.copyWith(
                                color: appColorScheme(context).surfaceDim,
                              ),
                          softWrap: true,
                        ),
                      ],
                    )
                  : Image.file(
                      File(widget.image!.path),
                      fit: BoxFit.cover,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

// --------- IMAGE PICKER BOTTOM SHEET ------------
enum PhotoSource { camera, gallery }

typedef _ImagePickerBottomMenuCallback = void Function(PhotoSource);

class ImagePickerMenu extends StatelessWidget {
  final String title;
  final _ImagePickerBottomMenuCallback _callback;
  final bool isCameraOnly;

  const ImagePickerMenu(
    this.title,
    this._callback, {
    this.isCameraOnly = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bottomMenu = Row(
      mainAxisAlignment: isCameraOnly
          ? MainAxisAlignment.center
          : MainAxisAlignment.spaceEvenly,
      children: [
        ImagePickerOption(
          Icon(
            Icons.camera_alt,
            size: 24,
            color: appColorScheme(context).primary,
          ),
          "Ambil Foto",
          () => _callback(PhotoSource.camera),
        ),
        Visibility(
          visible: !isCameraOnly,
          child: ImagePickerOption(
            Icon(
              Icons.document_scanner,
              size: 24,
              color: appColorScheme(context).primary,
            ),
            "Pilih dari Galeri",
            () => _callback(PhotoSource.gallery),
          ),
        ),
      ],
    );

    return _BottomMenuContainer(
      title,
      bottomMenu,
    );
  }
}

class _BottomMenuContainer extends StatelessWidget {
  final String _title;
  final Widget _child;

  const _BottomMenuContainer(
    this._title,
    this._child,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text(
              _title,
              textAlign: TextAlign.start,
              style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 24),
            Center(child: _child),
          ],
        ),
      ),
    );
  }
}

typedef _ImagePickerOptionCallback = void Function();

class ImagePickerOption extends StatelessWidget {
  final Widget _icon;
  final String _label;
  final _ImagePickerOptionCallback _callback;

  const ImagePickerOption(
    this._icon,
    this._label,
    this._callback, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final iconContainer = Container(
      padding: const EdgeInsets.all(12),
      height: 60,
      width: 60,
      decoration: BoxDecoration(
        color: appColorScheme(context).primary.withOpacity(0.2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: _icon,
    );

    return MaterialButton(
      onPressed: () => _callback(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          iconContainer,
          const SizedBox(height: 16),
          Text(
            _label,
            textAlign: TextAlign.start,
            style: appTextTheme(context).bodyMedium,
          ),
        ],
      ),
    );
  }
}

Future<XFile?> pickDocumentImage(
  BuildContext bottomSheetcontext,
  ImageSource source,
) async {
  final ImagePicker picker = ImagePicker();
  Navigator.of(bottomSheetcontext).pop();
  final pickedImage = await picker.pickImage(source: source);
  if (pickedImage == null) {
    return null;
  }
  return pickedImage;
}
