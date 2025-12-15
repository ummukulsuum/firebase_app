// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class AddDonors extends StatefulWidget {
//   final String? docId;
//   final String? name;
//   final String? contact;
//   final String? bloodGroup;

//   const AddDonors({
//     super.key,
//     this.docId,
//     this.name,
//     this.contact,
//     this.bloodGroup,
//   });

//   @override
//   State<AddDonors> createState() => _AddDonorsState();
// }

// class _AddDonorsState extends State<AddDonors> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController contactController = TextEditingController();

//   final List<String> bloodGroups = [
//     'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
//   ];
//   String? selectedBloodGroup;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.docId != null) {
//       nameController.text = widget.name!;
//       contactController.text = widget.contact!;
//       selectedBloodGroup = widget.bloodGroup;
//     }
//   }

//   Future<void> saveDonor() async {
//     if (nameController.text.isEmpty ||
//         contactController.text.isEmpty ||
//         selectedBloodGroup == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please fill all fields')),
//       );
//       return;
//     }

//     try {
//       if (widget.docId == null) {
//         // CREATE
//         await FirebaseFirestore.instance.collection('donors').add({
//           'name': nameController.text,
//           'contact': contactController.text,
//           'bloodGroup': selectedBloodGroup,
//           'timestamp': FieldValue.serverTimestamp(),
//         });
//       } else {
//         // UPDATE
//         await FirebaseFirestore.instance
//             .collection('donors')
//             .doc(widget.docId)
//             .update({
//           'name': nameController.text,
//           'contact': contactController.text,
//           'bloodGroup': selectedBloodGroup,
//         });
//       }

//       Navigator.pop(context);
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text(e.toString())));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           widget.docId == null ? 'Add Donor' : 'Update Donor',
//           style: const TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blueGrey,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           children: [
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 hintText: 'Donor Name',
//               ),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: contactController,
//               keyboardType: TextInputType.number,
//               maxLength: 10,
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 hintText: 'Contact Number',
//               ),
//             ),
//             const SizedBox(height: 10),
//             DropdownButtonFormField<String>(
//               value: selectedBloodGroup,
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: 'Blood Group',
//               ),
//               items: bloodGroups
//                   .map(
//                     (bg) => DropdownMenuItem(
//                       value: bg,
//                       child: Text(bg),
//                     ),
//                   )
//                   .toList(),
//               onChanged: (val) {
//                 setState(() => selectedBloodGroup = val);
//               },
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size(double.infinity, 50),
//                 backgroundColor: Colors.blueGrey,
//               ),
//               onPressed: saveDonor,
//               child: Text(
//                 widget.docId == null ? 'Add Donor' : 'Update Donor',
//                 style: const TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:firebase_prac/controller/donor_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddDonors extends StatefulWidget {
  final String? id;
  final String? name;
  final String? contact;
  final String? bloodGroup;

  const AddDonors({
    super.key,
    this.id,
    this.name,
    this.contact,
    this.bloodGroup,
  });

  @override
  State<AddDonors> createState() => _AddDonorsState();
}

class _AddDonorsState extends State<AddDonors> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  final List<String> bloodGroups = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
  ];
  String? selectedBloodGroup;

  @override
  void initState() {
    super.initState();
    if (widget.id != null) {
      nameController.text = widget.name!;
      contactController.text = widget.contact!;
      selectedBloodGroup = widget.bloodGroup;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DonorController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.id == null ? 'Add Donor' : 'Update Donor',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Name',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: contactController,
              keyboardType: TextInputType.number,
              maxLength: 10,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Contact',
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField(
              value: selectedBloodGroup,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Blood Group',
              ),
              items: bloodGroups
                  .map((bg) => DropdownMenuItem(
                        value: bg,
                        child: Text(bg),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() => selectedBloodGroup = val);
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blueGrey,
              ),
              onPressed: () async {
                if (widget.id == null) {
                  await controller.addDonor(
                    name: nameController.text,
                    contact: contactController.text,
                    bloodGroup: selectedBloodGroup!,
                  );
                } else {
                  await controller.updateDonor(
                    id: widget.id!,
                    name: nameController.text,
                    contact: contactController.text,
                    bloodGroup: selectedBloodGroup!,
                  );
                }
                Navigator.pop(context);
              },
              child: Text(
                widget.id == null ? 'Add Donor' : 'Update Donor',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
