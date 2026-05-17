import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  final String name;

  const PdfViewerScreen({
    Key? key,
    required this.pdfUrl,
    required this.name,
  }) : super(key: key);

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  String? _localPath;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _preparePdf();
  }

  Future<void> _preparePdf() async {
    try {
      if (widget.pdfUrl.startsWith('http')) {
        // Note: For full production, add downloading here via http package
        setState(() => _hasError = true);
        return;
      } else if (widget.pdfUrl.startsWith('assets/')) {
        final ByteData bytes = await rootBundle.load(widget.pdfUrl);
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/${widget.pdfUrl.split('/').last}');
        await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
        if (mounted) {
          setState(() {
            _localPath = file.path;
            _isLoading = false;
          });
        }
      } else {
        // Local file
        if (mounted) {
          setState(() {
            _localPath = widget.pdfUrl;
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.name,
          style: const TextStyle(color: Colors.black, fontSize: 16),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_hasError) {
      return const Center(child: Text("Unable to load PDF"));
    }
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_localPath != null) {
      return PDFView(
        filePath: _localPath,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: false,
        pageFling: false,
      );
    }
    return const SizedBox.shrink();
  }
}
