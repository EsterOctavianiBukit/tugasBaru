import 'package:flutter/material.dart';

void main() {
  runApp(const NailArtApp());
}

class NailArtApp extends StatelessWidget {
  const NailArtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nail Art Booking',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const HomePage(),
    );
  }
}

class Booking {
  String name;
  String service;
  String date;
  String time;
  int price;

  Booking({
    required this.name,
    required this.service,
    required this.date,
    required this.time,
    required this.price,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Booking> bookings = [];

  final Map<String, int> services = {
    "Basic Nail Art": 50000,
    "Gel Polish": 80000,
    "Acrylic Nails": 120000,
    "Custom Design": 150000,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nail Art Booking"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Daftar Layanan",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ...services.entries.map((e) => Card(
                child: ListTile(
                  title: Text(e.key),
                  trailing: Text("Rp ${e.value}"),
                ),
              )),
          const SizedBox(height: 20),
          ElevatedButton(
            child: const Text("Booking Sekarang"),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingPage(services: services),
                ),
              );

              if (result != null) {
                setState(() {
                  bookings.add(result);
                });
              }
            },
          ),
          const SizedBox(height: 20),
          const Text(
            "Data Booking",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ...bookings.map((b) => Card(
                child: ListTile(
                  title: Text(b.name),
                  subtitle: Text(
                      "${b.service}\n${b.date} - ${b.time}"),
                  trailing: Text("Rp ${b.price}"),
                ),
              )),
        ],
      ),
    );
  }
}

class BookingPage extends StatefulWidget {
  final Map<String, int> services;

  const BookingPage({super.key, required this.services});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final TextEditingController nameController = TextEditingController();
  String? selectedService;
  String selectedDate = "";
  String selectedTime = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Booking"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nama",
              ),
            ),
            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              hint: const Text("Pilih Layanan"),
              value: selectedService,
              items: widget.services.keys
                  .map((service) => DropdownMenuItem(
                        value: service,
                        child: Text(service),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedService = value;
                });
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              child: const Text("Pilih Tanggal"),
              onPressed: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );

                if (picked != null) {
                  setState(() {
                    selectedDate =
                        "${picked.day}-${picked.month}-${picked.year}";
                  });
                }
              },
            ),
            Text(selectedDate),

            const SizedBox(height: 10),

            ElevatedButton(
              child: const Text("Pilih Jam"),
              onPressed: () async {
                TimeOfDay? picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (picked != null) {
                  setState(() {
                    selectedTime = picked.format(context);
                  });
                }
              },
            ),
            Text(selectedTime),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Simpan Booking"),
              onPressed: () {
                if (nameController.text.isEmpty ||
                    selectedService == null ||
                    selectedDate.isEmpty ||
                    selectedTime.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Lengkapi data!")),
                  );
                  return;
                }

                final booking = Booking(
                  name: nameController.text,
                  service: selectedService!,
                  date: selectedDate,
                  time: selectedTime,
                  price: widget.services[selectedService]!,
                );

                Navigator.pop(context, booking);
              },
            )
          ],
        ),
      ),
    );
  }
}