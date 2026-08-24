import 'package:flutter/material.dart'; //import the flutter UI library

void main () => runApp(MyApp()); //App Entry Point

class MyApp extends StatelessWidget { 
  //A Widget with no changing of data

 @override
   Widget build(BuildContext context) { 
    return MaterialApp(
      home: FirstScreen(),
    );


   }
}

class FirstScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) { //describe what we display
  
  return Scaffold( //basic screen layout //app bar and body

  appBar: AppBar(title: Text ('My First App')),
  body: Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.star, size: 40),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.thumb_up, size: 40),
            Icon(Icons.thumb_down, size: 40),
          ],
          ),// Row
          SizedBox(height: 10),
          Text('Hellow Fluter'),
          SizedBox(height: 20),
          ElevatedButton (
            onPressed: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => SecondScreen()),
             );   
            },
            child: Text('Go to Second Screen'),
           ) //ElevatedButton
          ],
        ) //Column
      ), //Center
    ); //Scaffold 
  }
}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Go back')), //ElevatedButton
      ),
    );
  }
}




// @override
//   Widget build(BuildContext context) { //describe what we display
  
//   return MaterialApp( //root widget that enables material style
//   home: Scaffold( //basic screen layout

//   appBar: AppBar(title: Text ('My First App')),
//   body: Center(
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(Icons.star, size: 40),
//         SizedBox(height: 30),
//       Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         Icon(Icons.thumb_up, size: 40),
//         Icon(Icons.thumb_down, size: 40),
//       ],
//       ),// Row
//       SizedBox(height: 10),
//       Text('Hellow Fluter'),
      
//       ],
//     ) //Column
//   ), //Center

//   ), //Scaffold

//   ); //MaterialApp
  
//   }