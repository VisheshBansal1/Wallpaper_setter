import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';

class FullScreen extends StatefulWidget {
  final String imageUrl;
  const FullScreen({super.key, required this.imageUrl});

  @override
  State<FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<FullScreen> {
  Future<void> setWallpaperOnHomeScreen() async {
    final wallpaperManager = WallpaperManagerFlutter();
    final int location = WallpaperManagerFlutter.homeScreen;

    try {
      // DefaultCacheManager().getSingleFile returns a File
      final file = await DefaultCacheManager().getSingleFile(widget.imageUrl);

      final bool result = await wallpaperManager.setWallpaper(file, location);
      if (result) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Wallpaper set ✅')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to set wallpaper ❌')),
        );
      }
    } catch (e) {
      // print('Error setting wallpaper: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Future<void> setWallpaperOnLockScreen() async {
    final wallpaperManager = WallpaperManagerFlutter();
    final int location = WallpaperManagerFlutter.lockScreen;

    try {
      final file = await DefaultCacheManager().getSingleFile(widget.imageUrl);

      final bool result = await wallpaperManager.setWallpaper(file, location);
      if (result) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Wallpaper set ✅')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to set wallpaper ❌')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Future<void> setWallpaperOnBothScreen() async {
    final wallpaperManager = WallpaperManagerFlutter();
    final int location = WallpaperManagerFlutter.bothScreens;

    try {
      final file = await DefaultCacheManager().getSingleFile(widget.imageUrl);
      final bool result = await wallpaperManager.setWallpaper(file, location);
      if (result) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Wallpaper set ✅')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to set wallpaper ❌')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(child: Container(child: Image.network(widget.imageUrl))),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Set Wallpaper'),
                    content: const Text('Choose where to set the wallpaper'),
                    actions: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              setWallpaperOnHomeScreen();
                            },
                            child: const Text('Home Screen'),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              setWallpaperOnLockScreen();
                            },
                            child: const Text('Lock Screen'),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              setWallpaperOnBothScreen();
                            },
                            child: const Text('Both Screens'),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              );
            },
            child: Container(
              height: 70,
              width: double.infinity,
              color: Colors.white,
              child: Center(child: Text('Set to Walpaper')),
            ),
          ),
        ],
      ),
    );
  }
}
