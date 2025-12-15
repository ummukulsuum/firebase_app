// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'add_donors.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   Future<void> deleteDonor(String id) async {
//     await FirebaseFirestore.instance.collection('donors').doc(id).delete();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Blood Donation', style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//         backgroundColor: Colors.blueGrey,
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('donors')
//             .orderBy('timestamp', descending: true)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final donors = snapshot.data!.docs;

//           if (donors.isEmpty) {
//             return const Center(child: Text('No donors available'));
//           }

//           return ListView.builder(
//             itemCount: donors.length,
//             itemBuilder: (context, index) {
//               final donor = donors[index];

//               return Card(
//                 margin: const EdgeInsets.all(8),
//                 child: ListTile(
//                   title: Text(donor['name']),
//                   subtitle:
//                       Text('${donor['bloodGroup']}  |  ${donor['contact']}'),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(
//                         icon: const Icon(Icons.edit, color: Colors.blue),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => AddDonors(
//                                 docId: donor.id,
//                                 name: donor['name'],
//                                 contact: donor['contact'],
//                                 bloodGroup: donor['bloodGroup'],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.delete, color: Colors.red),
//                         onPressed: () => deleteDonor(donor.id),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.blueGrey,
//         child: const Icon(Icons.add, color: Colors.white),
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const AddDonors()),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:firebase_prac/controller/donor_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'add_donors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DonorController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Blood Donors', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: StreamBuilder(
        stream: controller.getDonors(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final donors = snapshot.data!.docs;

          if (donors.isEmpty) {
            return const Center(child: Text('No donors found'));
          }

          return ListView.builder(
            itemCount: donors.length,
            itemBuilder: (context, index) {
              final donor = donors[index];

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(donor['name']),
                  subtitle:
                      Text('${donor['bloodGroup']} | ${donor['contact']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddDonors(
                                id: donor.id,
                                name: donor['name'],
                                contact: donor['contact'],
                                bloodGroup: donor['bloodGroup'],
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () =>
                            controller.deleteDonor(donor.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddDonors()),
          );
        },
      ),
    );
  }
}
