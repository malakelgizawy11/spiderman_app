import 'package:flutter/material.dart';

void main() {
  runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: App1(),
      ));
}
////  (-) ---> to create private variable in dart
class App1 extends StatelessWidget {  /// stl ----> create stateless class

  @override
  Widget build(BuildContext context) {
    return Scaffold(        ///width: double.infinity --> covers all screen (any phone)

        body: Center(child: Container(width: double.infinity,height: double.infinity,decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black,Colors.red]
          ,begin:Alignment.topLeft  ,end:Alignment.bottomRight,),)
        ,child: Center(child: Column(
            children: [
              SizedBox(height:200 ,),
              Image.asset("images/image_1_spider.png",width: 400,height: 200,fit:BoxFit.contain,)    /// image-->container(padding)

              ,Center(child: Column(children: [                                            /// alt+enter ---->wrap with container
                Text("Spider-Man:Brand New Day",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.yellow
                ,fontSize: 28),
                )
               ,SizedBox(height: 20,),
               Text("Welcome!",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15)),SizedBox(height: 5,),
                Text("Book your movie ticket now and enjoy the show",style: TextStyle(color: Colors.white
                    ,fontWeight: FontWeight.bold,fontSize: 15
                ))
                ,SizedBox(height: 25,),
                ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,maximumSize: Size(310,60)) /// can be in sized box
                    ,onPressed: ()
                    {Navigator.push(context,MaterialPageRoute(builder:(context) => App2()));}
                    , child: Center(child:Text("Enter App",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),) ,))
              ],),),
            ],
          ),),),
    ));
  }
}
class App2 extends StatelessWidget{
  ValueNotifier<double> ticketCount = ValueNotifier(1); //ValueNotifier---->to be changed-------
         //  1----> the first value
 /* double sceenHight=MediaQuery.of(context).size.height;// sreen hight of any device
  double sceenWidth=MediaQuery.of(context).size.width; */
 @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(title: Text("  "),backgroundColor: Colors.black,),
    body: Center(child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black,Colors.red]
      ,begin:Alignment.topLeft  ,end:Alignment.bottomRight,)),child: Container(
      child: Column(
        children: [
          Padding(padding:EdgeInsetsGeometry.all(10) ,child:Image.asset("images/image_2_spider.png",height: 350,fit:BoxFit.contain,) ,)
          ,Wrap(children: [
            Padding(padding: EdgeInsetsGeometry.all(5),child: Text("Peter Parker faces new challenges in this exciting chapter full of action and adventure"
              ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),))
          ])
          ,SizedBox(height: 10,)
          ,Center(child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Colors.indigo[900]),width: 350,height: 140
            ,child: Column(children: [
             SizedBox(height: 10,),
              Row(children: [SizedBox(width: 5,),Icon(Icons.timer,color: Colors.yellow,),SizedBox(width: 5,),Text("Duration        : 2h 18m",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)],)
              ,SizedBox(height: 5,)
              ,Row(children: [SizedBox(width: 5,),Icon(Icons.face,color: Colors.yellow,),SizedBox(width: 5,),Text("Genre             : Action",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)])
              ,SizedBox(height: 5,)
              ,Row(children: [SizedBox(width: 5,),Icon(Icons.date_range,color: Colors.yellow,),SizedBox(width: 5,),Text("Release Year : 2026",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)])
              ,SizedBox(height: 5,)
              ,Row(children: [SizedBox(width: 5,),Icon(Icons.rate_review_outlined,color: Colors.yellow,),SizedBox(width: 5,),Text("Rating            : 4.9/5",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)])
            ],),),)
          ,SizedBox(height: 10,)

           //sliderrr
          , ValueListenableBuilder<double>(valueListenable:ticketCount, builder: (context,value,child)
          {
            return Column(
            children: [
              Text("Number of Tickets ${ticketCount.value.toInt()}",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),)

              ,Slider(value: value,min: 0,max: 10,divisions: 9,activeColor: Colors.yellow, onChanged: (newValue){
                ticketCount.value=newValue;
              })],
          );


          })
          ///slider

          /*,SliderTheme(data: SliderTheme.of(context).copyWith(trackHeight: 2
              ,activeTrackColor:Colors.white,inactiveTrackColor:Colors.white ///color of the line
          //,activeTickMarkColor: Colors.yellow,inactiveTickMarkColor: Colors.yellow ///points on line
          ,thumbColor: Colors.yellow  /// the circle
          ,thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10)),
              child: Slider(value: value,min: 0,max: 10,divisions: 9, onChanged: (newValue){
                  ticketCount.value=newValue;
              }))
          */

          ,ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent[700],maximumSize: Size(310,60))
              ,onPressed: ()
              {Navigator.push(context,MaterialPageRoute(builder:(context) => App3.getNumofTickets(ticketCount.value.toInt())));}
              , child: Center(child:Text("Go to Booking",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.white),) ,))


        ],
      ),
    ),),),
   );
  }
}

class App3 extends StatelessWidget{
  int totalSeats = 20;
  List<bool> isSelected = List.filled(20, false,);
  ValueNotifier<int> refreshSignal = ValueNotifier(0,);
  int get selectedCount => isSelected.where((seat) => seat == true).length;
  int ticketsNum= 0;

  App3.getNumofTickets(this.ticketsNum);

  ///grid view
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Select Your Seats",style: TextStyle(color: Colors.red,fontSize: 15),)
          ,backgroundColor: Colors.black,),


        body: Center(child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black,Colors.red]
          ,begin:Alignment.topLeft  ,end:Alignment.bottomRight,))


          ,child:  ValueListenableBuilder<int>(valueListenable: refreshSignal, builder: (context,selectedSeats,child){
            return Column(
              children: [SizedBox(height: 10,),
                Center(child: Text("Selected Seats :${refreshSignal.value.toInt()}",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 15),),)
                ,SizedBox(height: 10,)

                ,Container(width:380 ,height: 600,
                          child: Expanded(child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount
                (crossAxisCount: 4,crossAxisSpacing: 11,mainAxisSpacing: 11)
                  ,itemCount: totalSeats
                  , itemBuilder: (context, index) {
                              Color seatColor;
                              if (!isSelected[index]) {
                                seatColor = Colors.black;}
                              else if (index % 2 == 0) {seatColor = Colors.red;} else {
                                seatColor = Colors.yellow;}
                              return GestureDetector(
                                child: Container(
                                  height: 20, width: 20,
                                  decoration: BoxDecoration(color: seatColor,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.white24),
                                  ),
                                  child: Icon(
                                    Icons.event_seat,
                                    color: isSelected[index]
                                        ? Colors.black : Colors.white,))
                                ,onTap: () {
                                  if(refreshSignal.value.toInt() < ticketsNum){
                                isSelected[index] = !isSelected[index];
                                refreshSignal.value = refreshSignal.value + 1;
                              }}
                              );
                            },
                          )),
                        ),
                ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,maximumSize: Size(310,60)) /// can be in sized box

                    ,onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(   //message at the end of screen
                SnackBar(backgroundColor: Colors.green[700],
                content:Center( child:Text("${refreshSignal.value.toInt()} Tickets Successfully Booked ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                ),)
                );
                }
                , child: Center(child:Text("Book Now",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),) ,))
                ],
                );
              }
            )
          )
        ));

}}
/*class App4 extends App3{

  @override
Widget build(BuildContext context) {
return Scaffold(
      appBar: AppBar(title: Text("  "),backgroundColor: Colors.black,),
    body: Center(child: Container(width: double.infinity,decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black,Colors.red]
              ,begin:Alignment.topCenter  ,end:Alignment.bottomCenter,)),child:Column(
      mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,
           children: [
             Text("${refreshSignal.value.toInt()}Successfully Booked ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 30),)
             ,SizedBox(height: 20,), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,maximumSize: Size(310,60)) /// can be in sized box
                ,onPressed: ()
                 {Navigator.push(context,MaterialPageRoute(builder:(context) => App1()));}
                 , child: Center(child:Text("Back To Home",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),) ,))
         //// seats idea ----> if index = odd number --> yellow ,else --> red
 ],
))));
}}
*/





