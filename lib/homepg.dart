import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:medicine_reminder_app/medicinescreen.dart';
import 'package:medicine_reminder_app/medicineprovider.dart';
import 'package:provider/provider.dart';


class homepg extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final meds = Provider.of<MedicineProvider>(context).medicines;

   return Scaffold(
     appBar: AppBar(
       backgroundColor:Colors.teal,
       title: Container(
padding: EdgeInsets.all(10),

         child: Row(children: [
           Container(
             width: 40,
             height: 40,
             decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(20),
             ),
             child: Icon(Icons.square),
             // child: Center(
             //   // child: Image.asset(
             //   //   "assets/images/medicine.png",
             //   //
             //   //   errorBuilder: (context, error, stackTrace) {
             //   //     print("Image Error: $error"); // Check console
             //   //     return Icon(Icons.medical_services, color: Colors.white); // Fallback
             //   //   },
             //   // ),
             //
             // ),
           ),
           SizedBox(width: 18),
           Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [


               Text("Medicine Reminder",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22,color: Colors.white)),

               Text("Never miss a dose",style: TextStyle( fontSize: 17,color: Colors.white)),

             ],
           ),
           SizedBox(width:  10),
           SizedBox(
             height: 30,
             width: 90,
             child: ElevatedButton(onPressed: (){

                      Navigator.push(context, MaterialPageRoute(builder: (context)=> medicinescreen()));

             },
                 style: ElevatedButton.styleFrom(
                   backgroundColor: Colors.orange,
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(14),
                     )
                 ),
                 child:Row(
                   mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Icon(Icons.add,color: Colors.white,),
                 Text("Add",style: TextStyle(color: Colors.white), ),
               ],
             )),
           )
         ],),
       ),


     ),
     body:

  Container(
color: Colors.teal.shade50,
    
    child: meds.isEmpty? 
    Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(20)),

        ),
      padding: EdgeInsets.all(20),
               height: 300,
               width: 300,

               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [

                   SizedBox(height:  20,),
                   Center(
                     child: Container(

                         child: Text("No medicines added",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30))),
                   ),
                   SizedBox(height:  20,),
                   Container(

                     height: 70,
                     width: 300,
                     child: ElevatedButton(
                         style: ElevatedButton.styleFrom(
                             elevation: 4,
                             backgroundColor: Colors.orange,
foregroundColor: Colors.white,
                             shape: RoundedRectangleBorder(
                               borderRadius: BorderRadius.circular(14),
                             )
                         ),
                         onPressed: (){
                           Navigator.push(context, MaterialPageRoute(builder: (context)=> medicinescreen()));
                         }, child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Icon(Icons.add),
                         SizedBox(width:  13),
                         Text("Add Medicine",style: TextStyle( fontWeight: FontWeight.bold, fontSize: 20),),
                       ],
                     )),
                   )
                 ],
               ),
             ),
    ): 
        Container(
          padding: EdgeInsets.all(10),
          child: ListView.builder(  itemCount: meds.length,
              itemBuilder: (context, index){
            return 
                Card(
                  child: ListTile(

                    title: Text(meds[index].name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    subtitle: Row(
                      children: [
                        Text(meds[index].dose),
                        SizedBox(width: 20,),
                        Text(meds[index].time.format(context)),
                      ],
                    ),
                    trailing: IconButton(onPressed: (){
                      Provider.of<MedicineProvider>(
                        context,
                        listen: false,
                      ).removeMedicine(index);


                    }, icon: Icon(Icons.delete),color: Colors.red,),
                  ),
                );
          }),
        ),
      
  ),

   );


  }

}