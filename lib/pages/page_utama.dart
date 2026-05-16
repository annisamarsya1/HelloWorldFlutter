import 'package:flutter/material.dart';
import 'package:hello_word/pages/form_register.dart';
import 'package:hello_word/pages/page_gambar2.dart';
import 'package:hello_word/pages/page_listview.dart';
import 'package:hello_word/pages/page_row_column.dart';
import 'package:hello_word/pages/page_simple_form.dart';
import 'package:hello_word/pages/page_stack.dart';
import 'package:hello_word/pages/page_gambar1.dart';

class PageUtama extends StatelessWidget {
  const PageUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MI 2 A PNP",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white
          ),

        ),
        backgroundColor: Colors.deepOrange,
      ),
      drawer: SizedBox(
        width: 250,
        child: Drawer(
          child: ListView(
            children: [
              UserAccountsDrawerHeader(accountName: Text("Annisa Marsya"),
                accountEmail: Text("annisamarsya1@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  radius: 55,
                  child: Icon(
                    Icons.person,
                    color: Colors.green,
                    size: 65,
                  ),
                ),
              ),

              ListTile(
                title: Text("Photo 1"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => PageGambar1())
                  );
                },
              ),
              ListTile(
                title: Text("Photo 2"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => PageGambar2())
                  );
                },
              ),
              ListTile(
                title: Text("Form Register"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => FormRegister())
                  );
                },
              )
            ],
          ),
        ),
      ),
      body: Center(
        child: Container(
          width: double.infinity,//lebih flexibel
          height: double.infinity,
          margin: EdgeInsets.all(20),//atas kanan kiri bawah
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: Colors.lightBlue,
              borderRadius: BorderRadius.circular(10)//bikin cekungan
          ),
          child: Column(
            children: [
              Text ('Selamat Datang di Apps Pertama MI 2A by Annisa Marsya',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.black
                ),
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.orange,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageStack())); //dari class A ke class B
                },
                child: Text('Page Stack'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.red,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageRowColumn())); //dari class A ke class B
                },
                child: Text('Page Row'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.yellow,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageColumn())); //dari class A ke class B
                },
                child: Text('Page Column'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.green,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageListview())); //dari class A ke class B
                },
                child: Text('Page List View'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.blueGrey,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageSimpleForm())); //dari class A ke class B
                },
                child: Text('Page Simple Form'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}