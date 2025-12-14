// import 'package:flutter/material.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';

// class PdfViewerScreen extends StatefulWidget {
//   final String pdfPath;

//   const PdfViewerScreen({super.key, required this.pdfPath});

//   @override
//   _PdfViewerScreenState createState() => _PdfViewerScreenState();
// }

// class _PdfViewerScreenState extends State<PdfViewerScreen> {
//   String errorMessage = '';

//   @override
//   void initState() {
//     super.initState();
//     _loadPdf();
//   }

//   Future<void> _loadPdf() async {
//     try {
//       final pdfPath = widget.pdfPath;

//       if (pdfPath == null || pdfPath.isEmpty) {
//         throw Exception('PDF path is empty or null');
//       }

//       setState(() {
//         errorMessage = '';
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load PDF: ${e.toString()}';
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('PDF Viewer'),
//       ),
//       body: errorMessage.isNotEmpty
//           ? Center(child: Text(errorMessage))
//           : PDFView(
//               filePath: widget.pdfPath,
//               onError: (error) {
//                 setState(() {
//                   errorMessage = 'Error loading PDF: $error';
//                 });
//               },
//               onRender: (pages) {
//                 setState(() {
//                   errorMessage = '';
//                 });
//               },
//             ),
//     );
//   }
// }
