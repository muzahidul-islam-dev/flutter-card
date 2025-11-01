import 'package:flutter/material.dart';

void main(){
  runApp(const Application());
}


class Application extends StatelessWidget{
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeActivity(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeActivity extends StatelessWidget{
  const HomeActivity({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rahat Hossain', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
        toolbarHeight: 70,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.phone), label: 'Contact'),
        ],
        onTap: (int index){
          if(index == 1){
            Navigator.push(context, MaterialPageRoute(builder: (context) => ContactActivity()));
          }
        },
      ),
    );
  }
}

class ContactActivity extends StatelessWidget{
  const ContactActivity({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Contact Activity', style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.blue,
          toolbarHeight: 70,
        ),
        body: Center(
          child: Card(
            elevation: 80,
            color: Colors.blue,
            shadowColor: Colors.blue,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(1000)),
            child: SizedBox(
              height: 200,
              width: 200,
              child: Center(
                child: Text('Card'),
              ),
            ),
          )
        ),
    );
  }
}