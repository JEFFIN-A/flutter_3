import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import the intl package

void main() {
  runApp(MyApp());
}

class Hotels {
  String hotelname;
  double price;
  String desc;
  String url; 
  Hotels({required this.hotelname, required this.desc, required this.price, required this.url});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Hotels>  hotelsList = [
    Hotels(hotelname: "Radisson blu", url: "assets/images/1.jpg", price: 28313, desc: "Experience luxurious stays and impeccable service at Radisson Blu."),
    Hotels(hotelname: "Taj", url: "assets/images/2.jpg", price: 34100, desc: "Taj Hotels offer a rich heritage and world-class hospitality."),
    Hotels(hotelname: "Luxe", url: "assets/images/3.jpg", price: 29213, desc: "Indulge in a premium experience with modern amenities at Luxe."),
    Hotels(hotelname: "Distrikt 9", url: "assets/images/4.jpg", price: 39213, desc: "Discover a trendy and vibrant atmosphere at Distrikt 9, ideal for the modern traveler."),
    Hotels(hotelname: "Darza", url: "assets/images/5.jpg", price: 18213, desc: "Enjoy a comfortable and affordable stay at Darza, your home away from home."),
    Hotels(hotelname: "Leela Palace", url: "assets/images/6.jpg", price: 24213, desc: "Leela Palace provides an opulent and regal experience with exceptional service."),
    Hotels(hotelname: "Au Revoir", url: "assets/images/7.jpg", price: 26213, desc: "Unwind and rejuvenate at Au Revoir, offering a peaceful and memorable retreat."),
    Hotels(hotelname: "Mango Hill", url: "assets/images/8.jpg", price: 39343, desc: "Escape to Mango Hill for a serene and picturesque getaway amidst nature's beauty."),
    Hotels(hotelname: "Leela Palace", url: "assets/images/6.jpg", price: 24213, desc: "Leela Palace provides an opulent and regal experience with exceptional service."),
    Hotels(hotelname: "Au Revoir", url: "assets/images/7.jpg", price: 26213, desc: "Unwind and rejuvenate at Au Revoir, offering a peaceful and memorable retreat."),
    Hotels(hotelname: "Mango Hill", url: "assets/images/8.jpg", price: 39343, desc: "Escape to Mango Hill for a serene and picturesque getaway amidst nature's beauty."),
    Hotels(hotelname: "Leela Palace", url: "assets/images/6.jpg", price: 24213, desc: "Leela Palace provides an opulent and regal experience with exceptional service."),
    Hotels(hotelname: "Au Revoir", url: "assets/images/7.jpg", price: 26213, desc: "Unwind and rejuvenate at Au Revoir, offering a peaceful and memorable retreat."),
    Hotels(hotelname: "Mango Hill", url: "assets/images/8.jpg", price: 39343, desc: "Escape to Mango Hill for a serene and picturesque getaway amidst nature's beauty."),
  ];

  @override
  Widget build(BuildContext context) {
    // Create a currency formatter for Indian Rupees
    final formatCurrency = NumberFormat.simpleCurrency(locale: 'en_IN', name: 'INR', decimalDigits: 2);

    return MaterialApp(
      title: "Hotels Overview Page",
      home: Scaffold(
        appBar: AppBar(title: const Text("Hotels Overview Page"), backgroundColor: Colors.amber),
        body: ListView.builder(
          itemCount: hotelsList.length,
          itemBuilder:(context, index) {
            final hotel = hotelsList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(hotel.url),
                    radius: 30, 
                  ),
                  title: Text(hotel.hotelname),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(formatCurrency.format(hotel.price)),
                      Text(hotel.desc),
                    ],
                  ),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.orange,
                    ),
                    onPressed: (){
                      showDialog(
                        context: context, 
                        builder: (context)=> AlertDialog(
                          title: const Text("Booking Confirmation"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min, 
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Your booking has been placed for:"),
                              SizedBox(height: 8.0),
                              ListTile(
                                leading: CircleAvatar(
                                  backgroundImage: AssetImage(hotel.url),
                                  radius: 40,
                                ),
                                title: Text(hotel.hotelname, style: const TextStyle(fontWeight: FontWeight.bold)),
                                subtitle: Text(formatCurrency.format(hotel.price)),
                              ),
                              Divider(),
                              Text("Thank you for booking!"),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context), 
                              child: const Text("Ok")
                            )
                          ],
                        )
                      );
                    }, 
                    child: const Text('Book Now!')
                  ),
                  onTap: (){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${hotel.hotelname} selected - Price: ${formatCurrency.format(hotel.price)}"), // Format price in Snackbar
                        duration: const Duration(seconds: 2), 
                      )
                    );
                  }, 
                ),
                Divider(
                  color:Colors.orange
                ),
              ],
            );
          }, 
        )
      )
    );
  }
}
