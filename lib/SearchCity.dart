import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Searchcity extends StatefulWidget {
  const Searchcity({super.key});

  @override
  State<Searchcity> createState() => _SearchcityState();
}

class _SearchcityState extends State<Searchcity> {
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _cities = [];
   String apikey = "07f663ef14d62d43c4419f19a83d44af";

   void _searchCity(String query) async{
     if(query.isEmpty){
       setState(() {
         _cities = [];
       });
       return;
     }
     final url = 'http://api.openweathermap.org/geo/1.0/direct?q=$query&limit=10&appid=$apikey';
     final response = await http.get(Uri.parse(url));

     if(response.statusCode == 200){
       setState(() {
         _cities = json.decode(response.body);
       });
     } else {
       print("error fetching cities");
     }
   }
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              if (_searchController.text.isNotEmpty) {
                Navigator.pop(context, _searchController.text);
              }
            },
            icon: const Icon(Icons.check, color: Colors.grey, size: 28),
          ),

        ],
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.grey, size: 28),
        ),
        title: const Text(
          "Manage cities",
          style: TextStyle(color: Colors.grey, fontSize: 22),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              cursorColor: Colors.white,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.blue),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.close, color: Colors.blue),
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                    });
                  },
                )
                    : null,
                hintText: "Search city",
                hintStyle: const TextStyle(
                  color: Colors.white54,
                  fontSize: 18,
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.12),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: _searchCity,
            ),
          ),
          Expanded(child: ListView.builder(itemCount: _cities.length,itemBuilder: (context,index){
            final city = _cities[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 6),
              child: GestureDetector(
                onTap: (){
                  if (_searchController.text.isNotEmpty) {
                    Navigator.pop(context, _searchController.text);
                  }
                },
                child: Container(
                  height: 90,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.blue,
                        Colors.blueGrey
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                  EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            city['name'],
                            style: TextStyle(
                                fontSize: 26,color: Colors.white),
                          ),
                          Text(
                            "${city['state']} , ${city['country']}",
                            style: TextStyle(
                                fontSize: 16,color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  )
                )
              ),
            );
          }))
        ],
      ),
    );
  }
}
