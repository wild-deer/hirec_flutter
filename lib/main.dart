import 'package:flutter/material.dart';
import 'package:animations/animations.dart'; // 依然使用这个官方动画库

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. 提取出统一的翻页动画构建器，避免重复写大段代码
  const sharedAxisTransition = SharedAxisPageTransitionsBuilder(
  transitionType: SharedAxisTransitionType.horizontal, 
);

    return MaterialApp(
      title: 'Seamless Flip Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // 统一的全局底色
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            // ---- 核心修改：将所有可能运行的平台全部指定为相同的动画 ----
            TargetPlatform.android: sharedAxisTransition,
            TargetPlatform.iOS: sharedAxisTransition,
            TargetPlatform.fuchsia: sharedAxisTransition,
            TargetPlatform.linux: sharedAxisTransition,
            TargetPlatform.macOS: sharedAxisTransition,
            TargetPlatform.windows: sharedAxisTransition,
          },
        ),
      ),
      home: const Page1(),
    );
  }
}

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('页面 1'),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const Page2()),
            );
          },
          child: const Text('Go! (全平台无缝翻页)'),
        ),
      ),
    );
  }
}

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('页面 2'),
        backgroundColor: Colors.transparent,
      ),
      body: const Center(
        child: Text(
          'Page 2',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}