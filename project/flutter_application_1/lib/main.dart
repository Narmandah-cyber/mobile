import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grouped Lists Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: Scaffold(
        appBar: AppBar(title: const Text('Grouped Widgets Example')),
        body: ListView(
          children: const [
            Section(title: "1. Basic List", child: BasicListDemo()),
            Section(title: "2. Horizontal List", child: HorizontalListDemo()),
            Section(title: "3. Grid List", child: GridListDemo()),
            Section(title: "4. Mixed List", child: MixedListDemo()),
            Section(title: "5. Spaced Items List", child: SpacedItemsDemo()),
            Section(title: "6. Long List", child: LongListDemo()),
          ],
        ),
      ),
    );
  }
}

class Section extends StatelessWidget {
  final String title;
  final Widget child;

  const Section({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            SizedBox(height: 200, child: child), 
          ],
        ),
      ),
    );
  }
}

// ---------- 1. Basic List ----------
class BasicListDemo extends StatelessWidget {
  const BasicListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const <Widget>[
        ListTile(leading: Icon(Icons.map), title: Text('Map')),
        ListTile(leading: Icon(Icons.photo_album), title: Text('Album')),
        ListTile(leading: Icon(Icons.phone), title: Text('Phone')),
      ],
    );
  }
}

// ---------- 2. Horizontal List ----------
class HorizontalListDemo extends StatelessWidget {
  const HorizontalListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: <Widget>[
        Container(width: 120, color: Colors.purple),
        Container(width: 120, color: Colors.blue),
        Container(width: 120, color: Colors.green),
        Container(width: 120, color: Colors.yellow),
        Container(width: 120, color: Colors.orange),
      ],
    );
  }
}

// ---------- 3. Grid List ----------
class GridListDemo extends StatelessWidget {
  const GridListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      children: List.generate(6, (index) {
        return Container(
          margin: const EdgeInsets.all(8), // spacing
          decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: Text(
              'Item $index',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        );
      }),
    );
  }
}
// ---------- 4. Mixed List ----------
class MixedListDemo extends StatelessWidget {
  const MixedListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List<ListItem>.generate(
      20,
      (i) => i % 6 == 0
          ? HeadingItem('Heading $i')
          : MessageItem('Sender $i', 'Message body $i'),
    );

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ListTile(
          title: item.buildTitle(context),
          subtitle: item.buildSubtitle(context),
        );
      },
    );
  }
}

abstract class ListItem {
  Widget buildTitle(BuildContext context);
  Widget buildSubtitle(BuildContext context);
}

class HeadingItem implements ListItem {
  final String heading;
  HeadingItem(this.heading);

  @override
  Widget buildTitle(BuildContext context) =>
      Text(heading, style: Theme.of(context).textTheme.titleLarge);

  @override
  Widget buildSubtitle(BuildContext context) => const SizedBox.shrink();
}

class MessageItem implements ListItem {
  final String sender;
  final String body;
  MessageItem(this.sender, this.body);

  @override
  Widget buildTitle(BuildContext context) => Text(sender);

  @override
  Widget buildSubtitle(BuildContext context) => Text(body);
}

// ---------- 5. Spaced Items List ----------
class SpacedItemsDemo extends StatelessWidget {
  const SpacedItemsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (index) => Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: SizedBox(
            height: 60,
            child: Center(child: Text('Item $index')),
          ),
        ),
      ),
    );
  }
}

// ---------- 6. Long List ----------
class LongListDemo extends StatelessWidget {
  const LongListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List<String>.generate(50, (i) => 'Item $i');
    return ListView.builder(
      itemCount: items.length,
      prototypeItem: const ListTile(title: Text('Item 0')),
      itemBuilder: (context, index) => ListTile(title: Text(items[index])),
    );
  }
}
