import 'package:flutter/material.dart';

void main() => runApp(const CheapCarPartsApp());

class CheapCarPartsApp extends StatelessWidget {
  const CheapCarPartsApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CheapCarParts SA', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xffd71920), brightness: Brightness.light), useMaterial3: true),
    home: const MarketplaceHome(),
  );
}

class DocumentItem {
  final String title, vehicle, category, description;
  final double price;
  final bool free;
  const DocumentItem(this.title, this.vehicle, this.category, this.description, this.price, {this.free = false});
}

const sampleDocs = <DocumentItem>[
  DocumentItem('Mazda 323 B3 Engine Workshop Manual', 'Mazda 323 • B3 • 1989–1994', 'Workshop manual', 'Engine service information and maintenance reference.', 29.00),
  DocumentItem('VW Golf 4 Wiring Diagrams', 'Volkswagen Golf 4 • 1.6 / 2.0', 'Wiring diagram', 'Electrical circuits and component layouts.', 19.00),
  DocumentItem('Toyota Corolla Parts Catalogue', 'Toyota Corolla • 2004–2007', 'Parts catalogue', 'Illustrated catalogue to help identify replacement parts.', 35.00),
  DocumentItem('Basic Vehicle Service Checklist', 'All vehicles', 'Checklist', 'Printable maintenance checklist for DIY mechanics.', 0, free: true),
];

class MarketplaceHome extends StatefulWidget {
  const MarketplaceHome({super.key});
  @override State<MarketplaceHome> createState() => _MarketplaceHomeState();
}
class _MarketplaceHomeState extends State<MarketplaceHome> {
  String search = '';
  String category = 'All documents';
  final categories = ['All documents', 'Workshop manual', 'Wiring diagram', 'Parts catalogue', 'Checklist'];
  @override
  Widget build(BuildContext context) {
    final docs = sampleDocs.where((d) => (category == 'All documents' || d.category == category) && '${d.title} ${d.vehicle} ${d.category}'.toLowerCase().contains(search.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xff171717), foregroundColor: Colors.white,
        title: const Row(children: [Icon(Icons.car_repair, color: Color(0xffe3262e)), SizedBox(width: 8), Text('CheapCarParts ', style: TextStyle(fontWeight: FontWeight.bold)), Text('SA', style: TextStyle(color: Color(0xffe3262e), fontWeight: FontWeight.bold))]),
        actions: [TextButton.icon(onPressed: () => _uploadInfo(context), icon: const Icon(Icons.upload_file, color: Colors.white), label: const Text('Upload document', style: TextStyle(color: Colors.white)), const SizedBox(width: 12)]),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1100), child: ListView(padding: const EdgeInsets.all(20), children: [
        Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xff202020), borderRadius: BorderRadius.circular(18)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Find the right car document.', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('Affordable manuals, wiring diagrams and parts catalogues for South African mechanics.', style: TextStyle(color: Colors.white70))])),
        const SizedBox(height: 18), TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search make, model, engine or document…', border: OutlineInputBorder()), onChanged: (v) => setState(() => search = v)),
        const SizedBox(height: 12), Wrap(spacing: 8, children: categories.map((c) => ChoiceChip(label: Text(c), selected: category == c, onSelected: (_) => setState(() => category = c))).toList()),
        const SizedBox(height: 18), const Text('Popular documents', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), const SizedBox(height: 10),
        if (docs.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('No documents found. Try another search.')),
        ...docs.map((d) => Card(margin: const EdgeInsets.only(bottom: 12), child: Padding(padding: const EdgeInsets.all(16), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.picture_as_pdf, size: 36, color: Color(0xffd71920)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(d.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text(d.vehicle, style: TextStyle(color: Colors.grey.shade700)), const SizedBox(height: 5), Text(d.description), const SizedBox(height: 8), Text(d.free ? 'FREE' : 'R ${d.price.toStringAsFixed(2)}', style: const TextStyle(color: Color(0xffd71920), fontWeight: FontWeight.bold))])), const SizedBox(width: 8), FilledButton(onPressed: () => _downloadInfo(context, d), child: Text(d.free ? 'Download' : 'Buy / download'))]))),
        const SizedBox(height: 24), const Text('Marketplace demo • Prices and listings shown are sample content.', style: TextStyle(color: Colors.grey)),
      ]))),
    );
  }
  void _uploadInfo(BuildContext context) => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Upload a document'), content: const Text('This starter app shows the marketplace design. Real uploads, seller accounts and paid downloads need Firebase setup and a payment provider before launch.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))]));
  void _downloadInfo(BuildContext context, DocumentItem d) => showDialog(context: context, builder: (_) => AlertDialog(title: Text(d.title), content: Text(d.free ? 'This demo listing is marked free. A real download link must be connected to uploaded storage.' : 'Demo price: R ${d.price.toStringAsFixed(2)}. Secure checkout and file delivery must be connected before real sales.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))]));
}
