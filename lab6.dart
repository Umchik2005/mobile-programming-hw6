import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Task 2 
class UmchikProductCard extends StatelessWidget {
  final String itemTitle;
  final double itemPrice;
  final String myName = "Umchik";

  const UmchikProductCard({super.key, required this.itemTitle, required this.itemPrice});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          title: Text("$itemTitle - by $myName"),
          subtitle: Text("\$${itemPrice.toStringAsFixed(2)}"),
        ),
      );
}

// Task 3 
class UmchikLikeButton extends StatefulWidget {
  const UmchikLikeButton({super.key});
  @override
  State<UmchikLikeButton> createState() => _UmchikLikeButtonState();
}

class _UmchikLikeButtonState extends State<UmchikLikeButton> {
  bool _isLiked = false;
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.grey,
      );
}

// Task 4 
class UmchikInteractiveLikeButton extends StatefulWidget {
  const UmchikInteractiveLikeButton({super.key});
  @override
  State<UmchikInteractiveLikeButton> createState() => _UmchikInteractiveLikeButtonState();
}

class _UmchikInteractiveLikeButtonState extends State<UmchikInteractiveLikeButton> {
  bool _likedByUser = false;
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => setState(() => _likedByUser = !_likedByUser),
        child: Icon(_likedByUser ? Icons.favorite : Icons.favorite_border),
      );
}

// Task 5 
class UmchikUsernameForm extends StatefulWidget {
  const UmchikUsernameForm({super.key});
  @override
  State<UmchikUsernameForm> createState() => _UmchikUsernameFormState();
}

class _UmchikUsernameFormState extends State<UmchikUsernameForm> {
  String _username = "";
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Column(
        children: [
          TextField(onChanged: (val) => setState(() => _username = val)),
          const SizedBox(height: 10),
          Text("Username ($myName): $_username"),
        ],
      );
}

// Counter 
class UmchikCounterPage extends StatefulWidget {
  const UmchikCounterPage({super.key});
  @override
  State<UmchikCounterPage> createState() => _UmchikCounterPageState();
}

class _UmchikCounterPageState extends State<UmchikCounterPage> {
  int _counterValue = 1;
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text("Counter by $myName")),
        body: Center(child: Text("$_counterValue", style: const TextStyle(fontSize: 40))),
        floatingActionButton: Wrap(
          spacing: 10,
          children: [
            FloatingActionButton(
                onPressed: () => setState(() => _counterValue++),
                child: const Icon(Icons.add)),
            FloatingActionButton(
                onPressed: () => setState(() => _counterValue--),
                child: const Icon(Icons.remove)),
          ],
        ),
      );
}

// Visibility 
class UmchikVisibilityPage extends StatefulWidget {
  const UmchikVisibilityPage({super.key});
  @override
  State<UmchikVisibilityPage> createState() => _UmchikVisibilityPageState();
}

class _UmchikVisibilityPageState extends State<UmchikVisibilityPage> {
  bool _isVisible = true;
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text("Toggle Visibility - $myName")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Visibility(
                  visible: _isVisible,
                  child: const Text("Hello Umchik World", style: TextStyle(fontSize: 30))),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () => setState(() => _isVisible = !_isVisible),
                  child: const Text("Show/Hide")),
            ],
          ),
        ),
      );
}

// List Page 
class UmchikListPage extends StatefulWidget {
  const UmchikListPage({super.key});
  @override
  State<UmchikListPage> createState() => _UmchikListPageState();
}

class _UmchikListPageState extends State<UmchikListPage> {
  final umchikItems = <String>[];
  final umchikController = TextEditingController();
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text("List App by $myName")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(controller: umchikController),
              const SizedBox(height: 10),
              ElevatedButton(
                  onPressed: () => setState(() {
                        umchikItems.add("${umchikController.text} ($myName)");
                        umchikController.clear();
                      }),
                  child: const Text("Add Item")),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: umchikItems.length,
                  itemBuilder: (_, i) => ListTile(title: Text(umchikItems[i])),
                ),
              ),
            ],
          ),
        ),
      );
}

// Color Box 
class UmchikColorBoxPage extends StatefulWidget {
  const UmchikColorBoxPage({super.key});
  @override
  State<UmchikColorBoxPage> createState() => _UmchikColorBoxPageState();
}

class _UmchikColorBoxPageState extends State<UmchikColorBoxPage> {
  Color _boxColor = Colors.grey;
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text("Color Box - $myName")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 200, height: 200, color: _boxColor),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                children: [
                  ElevatedButton(
                      onPressed: () => setState(() => _boxColor = Colors.red),
                      child: const Text("Red")),
                  ElevatedButton(
                      onPressed: () => setState(() => _boxColor = Colors.green),
                      child: const Text("Green")),
                  ElevatedButton(
                      onPressed: () => setState(() => _boxColor = Colors.blue),
                      child: const Text("Blue")),
                ],
              ),
            ],
          ),
        ),
      );
}

// Greeting 
class UmchikNameManager extends StatefulWidget {
  const UmchikNameManager({super.key});
  @override
  State<UmchikNameManager> createState() => _UmchikNameManagerState();
}

class _UmchikNameManagerState extends State<UmchikNameManager> {
  String _currentName = "Umchik Guest";
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Greeting Page")),
        body: Center(child: UmchikGreeting(name: _currentName)),
      );
}

class UmchikGreeting extends StatelessWidget {
  final String name;
  final String myName = "Umchik";
  const UmchikGreeting({required this.name, super.key});
  @override
  Widget build(BuildContext context) =>
      Text("Hey $name, from $myName!", style: const TextStyle(fontSize: 30));
}

// Temperature 
class UmchikTemperatureConverter extends StatefulWidget {
  const UmchikTemperatureConverter({super.key});
  @override
  State<UmchikTemperatureConverter> createState() => _UmchikTemperatureConverterState();
}

class _UmchikTemperatureConverterState extends State<UmchikTemperatureConverter> {
  double _celsiusValue = 0.0;
  String myName = "Umchik";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text("Temp Converter - $myName")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Celsius (°C)"),
                onChanged: (v) =>
                    setState(() => _celsiusValue = double.tryParse(v) ?? 0.0),
              ),
              const SizedBox(height: 20),
              Text(
                "Fahrenheit: ${(_celsiusValue * 9 / 5 + 32).toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 24),
              ),
            ],
          ),
        ),
      );
}

// Survey 
class UmchikSurveyPage extends StatefulWidget {
  const UmchikSurveyPage({super.key});
  @override
  State<UmchikSurveyPage> createState() => _UmchikSurveyPageState();
}

class _UmchikSurveyPageState extends State<UmchikSurveyPage> {
  double _userScore = 6.5;
  String myName = "Umchik";
  String get feedback =>
      _userScore < 3 ? "Needs improvement" : _userScore < 7 ? "Average effort" : "Excellent!";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text("Survey ($myName)")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Slider(
                  value: _userScore,
                  min: 0,
                  max: 10,
                  onChanged: (v) => setState(() => _userScore = v)),
              Text(feedback, style: const TextStyle(fontSize: 24)),
            ],
          ),
        ),
      );
}
