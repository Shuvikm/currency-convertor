//import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
class CurrencyConverterMaterialPage extends StatefulWidget{
  const CurrencyConverterMaterialPage({super.key});
  
  
    @override
  State< CurrencyConverterMaterialPage> createState()
  => _CurrencyConverterMaterialPageState();
  }
class _CurrencyConverterMaterialPageState 
        extends State< CurrencyConverterMaterialPage>{
  double result=0;
   final TextEditingController textEditingController=TextEditingController(); 
   void convert(){
     
                  //debug,realse,profile
                  
                 setState(() {
                   result=double.parse(textEditingController.text)*81;
                 });
                
   }
 @override
  Widget build(BuildContext context){
    print('rebuilt');  
    final border=OutlineInputBorder(
      borderSide: const BorderSide(
        width: 2.0,
        style:BorderStyle.solid, 
      ),
      borderRadius: BorderRadius.circular(20),
    );
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
       
        backgroundColor:  Colors.blueGrey,
        elevation: 0,
         title:const Text('Currency Conveter'),
         centerTitle: true,
         
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text
             (
              'INR ${result !=0 ? result.toStringAsFixed(2): result.toStringAsFixed(0)}',
            style:const TextStyle(
              fontSize: 55,
              fontWeight: FontWeight.bold,
              color:Color.fromARGB(255, 255,  255,255),
            )
            ),
           //padding
           //contaniner
            Padding( 
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: textEditingController,
                style:const TextStyle(
                  color:Colors.black,
                ),
                decoration:InputDecoration(
                  hintText:'please enter the amount in usd',
                  hintStyle: const TextStyle(color:Colors.black,
                   ),
                   prefixIcon: const Icon(Icons.monetization_on_outlined),
                   prefixIconColor: Colors.black,
                   filled:true,
                   fillColor: Colors.white,
                   focusedBorder: border,
                   enabledBorder: border,
                   
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                  ),
              ),
            ),
            //button
            //padding
            //apperars like a text
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed:convert,
                 style: ElevatedButton.styleFrom(
                  
                  backgroundColor: (Colors.black),
                foregroundColor: 
                (Colors.white),
                minimumSize: const Size  (double.infinity,50), 
                   
                  shape:  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                   ),
                   
                 
                 ),
              child:const Text('Convet'),
              ),
                         
              ),
            
          ],
      ),
      )
    );
  }
  }


