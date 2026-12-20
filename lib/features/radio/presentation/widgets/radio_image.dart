import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/radio_image_cache.dart';

/// Station artwork: disk-cached, with a calm placeholder (initial letter) while loading
/// or when the image is unreachable — never a broken-image icon.
class RadioImage extends StatefulWidget {
  final String url;
  final String name;
  final double size;
  final double radius;

  const RadioImage({
    super.key,
    required this.url,
    required this.name,
    this.size = 50,
    this.radius = 8,
  });

  @override
  State<RadioImage> createState() => _RadioImageState();
}

class _RadioImageState extends State<RadioImage> {
  File? _file;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant RadioImage old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url) {
      _file = null;
      _resolve();
    }
  }

  Future<void> _resolve() async {
    final url = widget.url;
    final f = await RadioImageCache.instance.fileFor(url);
    if (!mounted || url != widget.url) return;
    if (f != null) setState(() => _file = f);
  }

  Widget _placeholder() {
    final trimmed = widget.name.trim();
    final initial = trimmed.isEmpty ? '' : String.fromCharCode(trimmed.runes.first);
    return Container(
      width: widget.size,
      height: widget.size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3C4A25), Color(0xFF283618)],
        ),
        borderRadius: BorderRadius.circular(widget.radius),
      ),
      child: initial.isEmpty
          ? Icon(Icons.radio, color: AppColors.lightGoldenAccent, size: widget.size * 0.45)
          : Text(
              initial,
              style: TextStyle(
                color: AppColors.lightGoldenAccent,
                fontWeight: FontWeight.bold,
                fontSize: widget.size * 0.42,
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.of(context).devicePixelRatio;
    final px = (widget.size * dpr).round();
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius),
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: _file == null
            ? _placeholder()
            : Image.file(
                _file!,
                width: widget.size,
                height: widget.size,
                fit: BoxFit.cover,
                cacheWidth: px,
                gaplessPlayback: true,
                errorBuilder: (_, __, ___) => _placeholder(),
              ),
      ),
    );
  }
}
