import 'package:flutter/cupertino.dart';

void main() => runApp(CupertinoButtonDemo());

class CupertinoButtonDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'CUPERTINO BUTTON DEMO',
      home: ButtonHomePage(),
    );
  }
}

class ButtonHomePage extends StatefulWidget {
  @override
  _ButtonHomePageState createState() => _ButtonHomePageState();
}

class _ButtonHomePageState extends State<ButtonHomePage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cupertino Button Demo'),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Counter: $counter',
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              // Basic CupertinoButton
              CupertinoButton(
                child: const Text('Increase Counter'),
                onPressed: () {
                  setState(() {
                    counter++;
                  });
                },
              ),
              const SizedBox(height: 20),

              // Disabled Button
              const CupertinoButton(
                child: Text('Disabled Button'),
                onPressed: null, // makes it disabled
              ),
              const SizedBox(height: 20),

              // Filled (Silver style) Button
              CupertinoButton.filled(
                child: const Text('Reset Counter'),
                onPressed: () {
                  setState(() {
                    counter = 0;
                  });
                },
              ),
              const SizedBox(height: 40),

              // Button with an Icon
              CupertinoButton(
                color: CupertinoColors.systemGrey,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(CupertinoIcons.heart_fill,
                        color: CupertinoColors.white),
                    SizedBox(width: 8),
                    Text('Like',
                        style: TextStyle(color: CupertinoColors.white)),
                  ],
                ),
                onPressed: () {
                  showCupertinoDialog(
                    context: context,
                    builder: (context) => CupertinoAlertDialog(
                      title: const Text('Thanks!'),
                      content: const Text('You liked this demo 💙🤍'),
                      actions: [
                        CupertinoDialogAction(
                          child: const Text('OK'),
                          onPressed: () => Navigator.pop(context),
                        )
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
