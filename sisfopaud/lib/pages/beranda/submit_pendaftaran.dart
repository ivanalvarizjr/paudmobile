import 'package:flutter/material.dart';
import 'package:sewa_mobil/pages/main_page.dart';
import 'package:sewa_mobil/pages/beranda/pop_up.dart';

class SubmitPendaftaran extends StatelessWidget {
  const SubmitPendaftaran({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: MediaQuery.of(context).size.width - 2 * 24,
      child: ElevatedButton(
        onPressed: () {
          showSuccessPopup(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(
          "Daftar",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
