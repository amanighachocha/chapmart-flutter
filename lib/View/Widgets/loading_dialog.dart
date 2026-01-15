import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'custom_loader.dart';

class LoadingDialog {
  static OverlayEntry? _overlayEntry;

  static void show({String message = 'Loading... Please wait'}) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.35),
                ),
              ),

              // Centered content
              Center(
                child: SizedBox(
                  child: Padding(
                    padding: const EdgeInsets.all(60.0),
                    child: Card(
                      color: Colors.white,
                      elevation: 10,
                      shadowColor: Colors.black38,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 32.0, horizontal: 60),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CustomLoader(),
                            if (message.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              Text(
                                message,
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    final context = Get.overlayContext ?? Get.context!;
    Overlay.of(context).insert(_overlayEntry!);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
