import 'package:flutter/material.dart';

/*
The purpose of this syntax is to import the flutter material design library
widgets, Ui Design (google design system)

import - dart keywords to include external libraries

package:flutter/ - refers to a material package that comes w/ flutter widgets

this is essential for building Flutter apps w/ standard UI.

*/

void main(){
  runApp(const MyApp());
}

/*
Entry point of the Flutter app

void main() - main function, starting point of any dart program.

runApp() Flutter Function that initializes the app and attach the root widget
(MyApp) to the screen

const MyApp() - creates an instance of the MyApp widget, marked constant for
compile-time optimization ( immutable configuration)

**/


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override //indicates this method overrides StatelessWidget build
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );

  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

@override
  Widget build(BuildContext context) {
    return Scaffold( // provides a standard page layout, AppBar, body, text etc.
      appBar: AppBar(
      title: const Text('Hello Flutter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/nb.jpg',
              width: 450,
              height: 450,
            ),
            const SizedBox(height: 20),
            const Text(
              'THE NOTEBOOK',
              style: TextStyle(fontSize: 27),
            ),
            const Text(
              'In a modern-day nursing home, an elderly man named Duke (Noah) reads a romantic story from a notebook to a fellow patient, Allie, who suffers from dementia. '
                  'The story is about their own past. In 1940s South Carolina, poor lumber mill worker Noah falls in love with wealthy heiress Allie. '
                  'Despite a passionate summer romance, her disapproving parents separate them. Noah writes to Allie every day for a year, but her mother hides the letters. Heartbroken, they go on with their lives—Noah serves in WWII, and Allie gets engaged to another man, Lon. Years later, Allie sees a newspaper photo of Noah standing in front of the dream house he built for her. '
                  'She visits him, and their love rekindles. Allie ultimately chooses Noah over Lon after discovering the hidden letters.In the present, Noah reads their love story to Allie daily in hopes of helping her remember. She briefly recognizes him, but her memory soon fades again. In the end, the two die peacefully in each others arms.',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            )
          ],
        )
      )
    );

  }
}
/*
defined as the root widget (main container) of the app

class MyApp extends StatelessWidget -MyApp is a custom class that's extends StatelessWidget

StatelessWidget - base class for widgets that do not hold mutable state

const MyApp({super.key}); - constructor super.key passes an optional key to the base class

key uniquely identify widgets tree

const - ensures immutable constructor


MaterialApp
- sets up app structure: navigation, themes, home screen
- title - visible in the task switcher
- theme - ThemeData(primarySwatch: Colors.blue) sets primary color palette
- home: const MyHomePage() sets an initial screen

**/