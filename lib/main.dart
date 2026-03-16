import 'package:flutter/material.dart';

void main() 
{
  runApp(const MyApp());
}

class MyApp extends StatelessWidget 
{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return MaterialApp
    (
      debugShowCheckedModeBanner: false,
      title: 'Recipe App',
      theme: ThemeData
      (
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      routes: {
        '/home': (context) => const MyHomePage(title: 'PinoyHub'),
      },
      home: const MyHomePage(title: 'PinoyHub'),
    );
  }
}

class MyHomePage extends StatefulWidget 
{
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> 
{
  @override
  Widget build(BuildContext context) 
  {
    return Scaffold
    (
      appBar: AppBar
      (
        backgroundColor: Colors.green.shade600,
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 4,
        title: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/home');
          },
          child: Text(
            'PinoyHub',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
      ),
      
      body: Center
      (
        child: Card
        (
          child: Padding
          (
            padding: EdgeInsets.all(24),

            child: Column
            (
              mainAxisAlignment: MainAxisAlignment.center,

              mainAxisSize: MainAxisSize.min,

              children: 
              [
                Icon
                (
                  Icons.restaurant_menu,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),

                SizedBox(height: 20),

                Text
                (
                  'Welcome to PinoyHub!',
                  style: TextStyle
                  (
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),

                SizedBox(height: 10),

                Text
                (
                  'Discover Philippines trending foods.',
                  style: TextStyle
                  (
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),

                SizedBox(height: 20),

                ElevatedButton
                (
                  onPressed: () 
                  {
                    Navigator.push
                    (
                      context,
                      MaterialPageRoute(builder: (context) => const RecipesPage()),
                    );
                  },

                  child: Text('Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RecipesPage extends StatelessWidget
{
  const RecipesPage({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold
    (
      appBar: AppBar
      (
        leading: IconButton
        (
          icon: Icon(Icons.arrow_back),

          onPressed: () 
          {
            Navigator.pop(context);
          },
        ),

        backgroundColor: Colors.green.shade600,
        centerTitle: true,
        elevation: 4,

        title: TextButton
        (
          onPressed: () 
          {
            Navigator.pushReplacementNamed(context, '/home');
          },

          child: Text
          (
            'PinoyHub',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
      ),

      body: Center
      (
        child: Card
        (
          child: Padding
          (
            padding: EdgeInsets.all(24),

            child: Column
            (
              mainAxisAlignment: MainAxisAlignment.start, 
              crossAxisAlignment: CrossAxisAlignment.start,

              children: 
              [
                Text
                (
                  'Recipes Page',
                  style: TextStyle
                  (
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),

                SizedBox(height: 20),

                Expanded
                (
                  child: ListView
                  (
                    padding: EdgeInsets.zero,
                    children: 
                    [
                      Card
                      (
                        child: ListTile
                        (                      
                          title: Text('Ilocos Empanada'),
                          subtitle: Text('A popular Filipino street food, originating from the northern Ilocos region.'),
                          
                          onTap: () 
                          {
                            // Show a snackbar when tapped
                          },
                        ),
                      ),

                      Card
                      (
                        child: ListTile
                        (
                          title: Text('Dubai Chewy Chocolate'),
                          subtitle: Text('Korean inspired; chewy cocoa dessert with pistachio-kataifi filling.'),
                          
                          onTap: () 
                          {
                            // Show a snackbar when tapped
                          },
                        ),
                      ),

                      Card
                      (
                        child: ListTile
                        (
                          title: Text('Dried Pusit'),
                          subtitle: Text('A savory Filipino dried squid, often served as a snack or appetizer.'),
                          
                          onTap: () 
                          {
                            // Show a snackbar when tapped
                          },
                        ),
                      ),

                      Card
                      (
                        child: ListTile
                        (
                          title: Text('Pater and Pastil'),
                          subtitle: Text('A packed rice dish from Mindanao, but called differently by region.'),

                          onTap: () 
                          {
                            // Show a snackbar when tapped
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
