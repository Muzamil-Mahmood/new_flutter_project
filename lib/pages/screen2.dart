import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '/submitt.dart';

class ScreenB extends StatelessWidget {
  final SubmitData? data;
  const ScreenB({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen B")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => context.go('/c'),
              child: const Text("Go to Screen C"),
            ),
            const SizedBox(height: 20),
            if (data != null) ...[
              _highlightText(data!.phrase),
              const SizedBox(height: 12),
              _highlightText(data!.hashtags.join(" ")),
            ]
          ],
        ),
      ),
    );
  }
}

Widget _highlightText(String text) {
  final regex = RegExp(r'#\w+');
  final spans = <TextSpan>[];
  int last = 0;

  for (final match in regex.allMatches(text)) {
    if (match.start > last) spans.add(TextSpan(text: text.substring(last, match.start)));
    spans.add(TextSpan(text: match.group(0), style: const TextStyle(color: Colors.blue)));
    last = match.end;
  }
  if (last < text.length) spans.add(TextSpan(text: text.substring(last)));

  return RichText(
    text: TextSpan(
      style: const TextStyle(color: Colors.black, fontSize: 16),
      children: spans,
    ),
  );
}
