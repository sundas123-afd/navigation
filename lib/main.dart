import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: FirstPage()));

class FirstPage extends StatefulWidget {
  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final name = TextEditingController();
  String msg = '';

  void nextPage() {
    if (name.text.trim() == 'Sundas') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SecondPage(userName: name.text),
        ),
      );
      setState(() => msg = '');
    } else {
      setState(() => msg = 'Invalid Name');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('First Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(hintText: 'Enter Name'),
            ),
            ElevatedButton(onPressed: nextPage, child: Text('Next')),
            Text(msg, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}

class SecondPage extends StatefulWidget {
  final String userName;
  const SecondPage({required this.userName});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  String msg = "Try Gestures 👇";
  Color color = Colors.blue;
  Offset pos = Offset.zero;
  bool showBox = true;
  bool absorbed = false;
  bool ignored = false;
  bool dropped = false;

  void update(String text) => setState(() => msg = text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Page')),
      body: Listener(
        onPointerDown: (_) => update("Pointer Down 🟢"),
        onPointerMove: (_) => update("Pointer Move 🔵"),
        onPointerUp: (_) => update("Pointer Up 🟣"),
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            // 🟩 GestureDetector on Hello Sundas
            GestureDetector(
              onTapDown: (_) => update("onTapDown 🔽"),
              onTapUp: (_) => update("onTapUp 🔼"),
              onTap: () => update("Tapped 👆"),
              onTapCancel: () => update("Tap Cancel ❌"),
              onDoubleTap: () => update("Double Tapped ✌️"),
              onLongPress: () {
                setState(() => color =
                    color == Colors.blue ? Colors.orange : Colors.blue);
                update("Long Pressed ⏱️ Color Changed");
              },
              onPanStart: (_) => update("Pan Start 🚀"),
              onPanUpdate: (d) =>
                  setState(() => pos += d.delta),
              onPanEnd: (_) => update("Pan End 🏁"),
              child: Transform.translate(
                offset: pos,
                child: Container(
                  height: 100,
                  alignment: Alignment.center,
                  color: color,
                  child: Text(
                    'Hello ${widget.userName}',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            ),

            SizedBox(height: 25),

            // 🟦 Dismissible (Flick)
            if (showBox)
              Dismissible(
                key: UniqueKey(),
                onDismissed: (_) => setState(() {
                  showBox = false;
                  update("Widget Dismissed 🧹 (Flick)");
                }),
                background: Container(color: Colors.red),
                child: Container(
                  height: 60,
                  color: Colors.green,
                  alignment: Alignment.center,
                  child: Text("Swipe Me →", style: TextStyle(fontSize: 18)),
                ),
              )
            else
              Text("Dismissed ✅", textAlign: TextAlign.center),

            SizedBox(height: 25),

            // 🟪 Draggable + DragTarget
            Draggable(
              data: "box",
              feedback: Container(
                width: 60,
                height: 60,
                color: Colors.purple,
                child: Center(child: Text("Dragging", style: TextStyle(color: Colors.white))),
              ),
              child: Container(
                width: 60,
                height: 60,
                color: Colors.purpleAccent,
                child: Center(child: Text("Drag Me", style: TextStyle(color: Colors.white))),
              ),
            ),
            const SizedBox(height: 10),
            DragTarget(
              onAccept: (_) {
                setState(() => dropped = true);
                update("Item Dropped 🎯");
              },
              builder: (_, __, ___) => Container(
                height: 60,
                width: 200,
                color: dropped ? Colors.lightGreen : Colors.grey.shade300,
                alignment: Alignment.center,
                child: Text(dropped ? "Dropped ✅" : "Drop Here 🎯"),
              ),
            ),

            const SizedBox(height: 25),

            // 🟥 IgnorePointer
            IgnorePointer(
              ignoring: ignored,
              child: ElevatedButton(
                onPressed: () => update("IgnorePointer Button Clicked"),
                child: Text("IgnorePointer Btn"),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() => ignored = !ignored);
                update(ignored ? "Pointer Ignored ❌" : "Pointer Active ✅");
              },
              child: Text(ignored ? "Enable Tap" : "Ignore Tap"),
            ),

            const SizedBox(height: 25),

            // 🟧 AbsorbPointer
            AbsorbPointer(
              absorbing: absorbed,
              child: ElevatedButton(
                onPressed: () => update("AbsorbPointer Button Clicked"),
                child: Text("AbsorbPointer Btn"),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() => absorbed = !absorbed);
                update(absorbed ? "Absorbing Touch ❌" : "Touch Active ✅");
              },
              child: Text(absorbed ? "Enable Touch" : "Absorb Touch"),
            ),

            const SizedBox(height: 25),

            // 🟨 Scrollable Example
            Container(
              height: 120,
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2)),
              child: ListView(
                children: const [
                  ListTile(title: Text("Scroll Item 1")),
                  ListTile(title: Text("Scroll Item 2")),
                  ListTile(title: Text("Scroll Item 3")),
                  ListTile(title: Text("Scroll Item 4")),
                  ListTile(title: Text("Scroll Item 5")),
                ],
              ),
            ),

            const SizedBox(height: 30),
            Text(
              msg,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Go Back')),
          ],
        ),
      ),
    );
  }
}
