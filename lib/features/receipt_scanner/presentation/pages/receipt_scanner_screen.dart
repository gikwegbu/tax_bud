import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/features/receipt_scanner/presentation/bloc/receipt_scanner_bloc.dart';
import 'package:taxbud/features/receipt_scanner/presentation/bloc/receipt_scanner_event.dart';
import 'package:taxbud/features/receipt_scanner/presentation/bloc/receipt_scanner_state.dart';

class ReceiptScannerScreen extends StatefulWidget {
  const ReceiptScannerScreen({super.key});

  @override
  State<ReceiptScannerScreen> createState() => _ReceiptScannerScreenState();
}

class _ReceiptScannerScreenState extends State<ReceiptScannerScreen> {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _cameras = await availableCameras();
    if (_cameras.isNotEmpty) {
      _controller = CameraController(_cameras.first, ResolutionPreset.high);
      await _controller!.initialize();
      if (mounted) setState(() {});
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: AppTheme.primary)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocConsumer<ReceiptScannerBloc, ReceiptScannerState>(
        listener: (context, state) {
          if (state is ReceiptExtracted) {
            _showExtractionResults(context, state);
          } else if (state is ReceiptConfirmed) {
            context.pop(); // Close dialog
            context.push('/add-expense', extra: state.extractedExpense);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              SizedBox.expand(child: CameraPreview(_controller!)),
              // Viewfinder overlay
              ColorFiltered(
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.6),
                  BlendMode.srcOut,
                ),
                child: Stack(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.transparent,
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          height: MediaQuery.of(context).size.height * 0.6,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // UI Controls
              SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 32,
                            ),
                            onPressed: () => context.pop(),
                          ),
                          const Spacer(),
                          const Text(
                            'Align receipt within frame',
                            style: TextStyle(color: Colors.white),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(
                              Icons.photo_library,
                              color: Colors.white,
                              size: 30,
                            ),
                            onPressed: () {
                              context.read<ReceiptScannerBloc>().add(
                                CaptureReceipt(),
                              ); // Mocks pickImage
                            },
                          ),
                        ],
                      ),
                    ),
                    if (state is ReceiptScannerLoading)
                      const Column(
                        children: [
                          CircularProgressIndicator(color: AppTheme.primary),
                          SizedBox(height: 16),
                          Text(
                            'Analyzing AI capabilities...',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 32.0),
                      child: GestureDetector(
                        onTap: () async {
                          if (state is! ReceiptScannerLoading) {
                            try {
                              final image = await _controller!.takePicture();
                              if (context.mounted) {
                                context.read<ReceiptScannerBloc>().add(
                                  ExtractText(image.path),
                                );
                              }
                            } catch (e) {
                              debugPrint('Capture error: $e');
                            }
                          }
                        },
                        child: Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                          ),
                          child: Center(
                            child: Container(
                              height: 60,
                              width: 60,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppTheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showExtractionResults(BuildContext context, ReceiptExtracted state) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bottomSheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Extracted Details',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildExtractedRow(
                'Supplier',
                state.supplierName,
                state.supplierConfidence,
              ),
              _buildExtractedRow(
                'Date',
                '${state.date.day}/${state.date.month}/${state.date.year}',
                state.dateConfidence,
              ),
              _buildExtractedRow(
                'Total (£)',
                state.totalAmount.toStringAsFixed(2),
                state.totalConfidence,
              ),
              _buildExtractedRow(
                'VAT (£)',
                state.vatAmount.toStringAsFixed(2),
                state.vatConfidence,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(bottomSheetContext);
                  context.read<ReceiptScannerBloc>().add(
                    ConfirmExtraction(
                      totalAmount: state.totalAmount,
                      vatAmount: state.vatAmount,
                      supplierName: state.supplierName,
                      date: state.date,
                    ),
                  );
                },
                child: const Text('Review & Save'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildExtractedRow(String label, String value, double confidence) {
    final Color confidenceColor = confidence > 0.8
        ? AppTheme.incomeGreen
        : (confidence > 0.5 ? AppTheme.accent : AppTheme.expenseRed);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
          Row(
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: confidenceColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
