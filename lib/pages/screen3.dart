import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled3/submitt.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  final phraseController = TextEditingController();
  final hashtagsController = TextEditingController();
  final RegExp hashtagRegex = RegExp(r'#\w+');
  final Set<String> manualHashtags = {};
  List<TextSpan> highlightedPhrase = [];

  @override
  void initState() {
    super.initState();
    phraseController.addListener(_onPhraseChange);
    hashtagsController.addListener(_onHashtagChange);
  }

  void _onPhraseChange() {
    final text = phraseController.text;
    final autoTags = hashtagRegex.allMatches(text).map((e) => e.group(0)!).toSet();
    final merged = {...manualHashtags, ...autoTags};
    hashtagsController.text = merged.join(" ");
    highlightedPhrase = _buildHighlightedSpans(text);
    setState(() {});
  }

  void _onHashtagChange() {
    manualHashtags.clear();
    manualHashtags.addAll(hashtagRegex.allMatches(hashtagsController.text).map((e) => e.group(0)!));
  }

  List<TextSpan> _buildHighlightedSpans(String text) {
    final spans = <TextSpan>[];
    int lastIndex = 0;
    for (final match in hashtagRegex.allMatches(text)) {
      if (match.start > lastIndex) spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      spans.add(TextSpan(text: match.group(0), style: const TextStyle(color: Colors.blue)));
      lastIndex = match.end;
    }
    if (lastIndex < text.length) spans.add(TextSpan(text: text.substring(lastIndex)));
    return spans;
  }

  void _submit() {
    final data = SubmitData(phraseController.text, hashtagsController.text.split(" "));
    context.go('/b', extra: data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen C")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Phrase"),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(border: Border.all()),
              child: RichText(
                text: TextSpan(style: const TextStyle(color: Colors.black), children: highlightedPhrase),
              ),
            ),
            TextField(controller: phraseController),
            const SizedBox(height: 16),
            const Text("Hashtags"),
            TextField(controller: hashtagsController),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text("Submit")),
          ],
        ),
      ),
    );
  }
}
