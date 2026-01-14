import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medicine_reminder_app/homepg.dart';
import 'package:medicine_reminder_app/medicineprovider.dart';
import 'package:provider/provider.dart';

import 'medicineclass.dart';
import 'notificationservice.dart';

class medicinescreen extends StatefulWidget{
  @override
  State<medicinescreen> createState() => _medicinescreenState();
}

class _medicinescreenState extends State<medicinescreen> {
  @override

  TextEditingController dosecontroller = TextEditingController();

  TextEditingController namecontroller = TextEditingController();

  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
            title:

           Text("Add medicine"),
        ),

            body:
      Container(
height: double.infinity,
        width: double.infinity,
        color: Colors.teal.shade50,
  child:Center(
    child: Container(
      padding: EdgeInsets.all(29),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(29),
        color: Colors.white,

      ),
      height: 530,
      width: 370,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Medicine Name", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
          SizedBox.square(dimension: 9),
          SizedBox(
            height: 60,
            width: 300,
            child: TextField(
              controller: namecontroller,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "eg : Aspirin, paracetamol",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white,
                    )
                ),
              ),
            ),
          ),
          SizedBox.square(dimension: 20),
          Text("Dose", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
          SizedBox.square(dimension: 9),
          SizedBox(
            height: 60,
            width: 300,
            child: TextField(
              controller: dosecontroller,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "eg : 1 tablet",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white,
                    )
                ),
              ),
            ),
          ),
          Text("Time", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
          SizedBox.square(dimension: 9),
          InkWell(
            onTap: ()async{
    final  time =  await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if(time!=null){
setState(() {
  selectedTime = time;
});



    }

            },
            child: Container(
              padding: EdgeInsets.only(left: 12, top: 18),
              height: 60,
              width: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12)),
          border: Border.all(
            color: Colors.grey,

          )
            ),
              child: Text(
                selectedTime == null
                    ? "Select Time"
                    : selectedTime!.format(context),
              ),

            ),
          ),
      SizedBox(height: 13,),
      Container(
        height: 60,
        width: 300,
        child :
            Container(
              padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  color: Colors.teal.shade50,
                  border: Border.all(
                    color: Colors.teal.shade100,
                  )
                ),
                child: Text("You'll get a notification at the scheduled time.", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500))),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),

        ),
      ),
          SizedBox(height: 17,),
          Row(children: [
            Container(

              height: 70,
              width: 150,
              child:
            OutlinedButton(onPressed: (){

              Navigator.push(context, MaterialPageRoute(builder: (context)=> homepg()));
            }, child: Text("Cancel")),
            ),
           SizedBox(width: 11),
            Container(

              height: 70,
              width: 150,

           child:
           ElevatedButton(onPressed: () async {
             if (namecontroller.text.isEmpty ||
                 dosecontroller.text.isEmpty ||
                 selectedTime == null) {
               ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text("Please fill all the fields")),
               );
               return;
             }

             final now = DateTime.now();
             final scheduledTime = DateTime(
               now.year,
               now.month,
               now.day,
               selectedTime!.hour,
               selectedTime!.minute,
             );

             final medicine = Medicine(
               name: namecontroller.text,
               dose: dosecontroller.text,
               hour: selectedTime!.hour,
               minute: selectedTime!.minute,
             );

             Provider.of<MedicineProvider>(context, listen: false)
                 .addMedicine(medicine);

             await NotificationService.scheduleNotification(
               id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
               title: "Medicine Reminder",
               body: "Take ${medicine.name} (${medicine.dose})",
               scheduledTime: scheduledTime,
             );

             Navigator.pushReplacement(
               context,
               MaterialPageRoute(builder: (context) => homepg()),
             );
           },

               style: ElevatedButton.styleFrom(
                 elevation: 4,
                 backgroundColor: Colors.orange,
                 foregroundColor: Colors.white,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(12),
                 ),
               ),
               child: Text("Add Medicine")),
            ),
          ],)
        ],
      ),
    ),
  ) ,
    ),


    );
  }}

