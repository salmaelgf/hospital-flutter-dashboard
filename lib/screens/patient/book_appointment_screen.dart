import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';

class BookAppointmentScreen extends StatefulWidget {
  final dynamic doctor;

  BookAppointmentScreen({required this.doctor});

  @override
  _BookAppointmentScreenState createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  DateTime? selectedDate;
  String? selectedTime;

  final List<String> availableTimes = [
    "09:00", "10:00", "11:00",
    "14:00", "15:00", "16:00"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor, // même couleur globale
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 2,
        title: Text(
          "Réserver un rendez-vous",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ⭐ CARD DOCTEUR
            _doctorCard(),

            SizedBox(height: 35),

            // DATE PICKER
            Text("Sélectionner une date",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                )),

            SizedBox(height: 12),

            _datePickerButton(),

            SizedBox(height: 35),

            // TIME PICKER
            Text("Sélectionner une heure",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                )),

            SizedBox(height: 15),

            _timeChips(),

            SizedBox(height: 40),

            // CONFIRM BUTTON
            _confirmButton(),
          ],
        ),
      ),
    );
  }

  // 🔹 DOCTOR CARD
  Widget _doctorCard() {
    return Container(
      padding: EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withOpacity(0.15),
            ),
            child: Icon(Icons.person, size: 40, color: primaryColor),
          ),
          SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.doctor["fullname"],
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6),
              Text(
                widget.doctor["specialty"],
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // 🔹 DATE PICKER BUTTON
  Widget _datePickerButton() {
    return ElevatedButton(
      onPressed: pickDate,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        selectedDate == null
            ? "Choisir une date"
            : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  // 🔹 TIME CHIPS
  Widget _timeChips() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: availableTimes.map((time) {
        bool isSelected = selectedTime == time;

        return ChoiceChip(
          label: Text(time),
          selected: isSelected,
          selectedColor: primaryColor,
          backgroundColor: Colors.white,
          labelStyle:
              TextStyle(color: isSelected ? Colors.white : Colors.black),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: primaryColor.withOpacity(0.4),
            ),
          ),
          onSelected: (_) => setState(() => selectedTime = time),
        );
      }).toList(),
    );
  }

  // 🔹 CONFIRM BUTTON
  Widget _confirmButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: submitAppointment,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          padding: EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          "Confirmer le rendez-vous",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // 🔹 PICK DATE
  Future<void> pickDate() async {
    DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 30)),
    );
    if (d != null) setState(() => selectedDate = d);
  }

  // 🔹 SUBMIT APPOINTMENT
  void submitAppointment() async {
    if (selectedDate == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez sélectionner une date et une heure")),
      );
      return;
    }

    final ok = await ApiService.bookAppointment(
      doctorId: widget.doctor["id"],
      patientId: 1, // remplacer par user connecté
      date: selectedDate.toString(),
      time: selectedTime!,
    );

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Rendez-vous confirmé !")),
      );
      Navigator.pop(context);
    }
  }
}
