import 'package:flutter/material.dart';
import 'package:hcraft/hcraft.dart';

import 'preview_scaffold.dart';

class InputPreview extends StatefulWidget {
  const InputPreview({super.key});

  @override
  State<InputPreview> createState() => _InputPreviewState();
}

class _InputPreviewState extends State<InputPreview> {
  final _controller = TextEditingController(text: 'input text');

  bool _isEnabled = true;
  bool _isError = false;
  bool _isSuccess = false;

  void _resetState() {
    setState(() {
      _isEnabled = true;
      _isError = false;
      _isSuccess = false;
    });
  }

  void _triggerError() {
    setState(() {
      _isEnabled = true;
      _isError = true;
      _isSuccess = false;
    });
  }

  void _triggerSuccess() {
    setState(() {
      _isEnabled = true;
      _isError = false;
      _isSuccess = true;
    });
  }

  void _toggleEnabled() {
    setState(() {
      _isEnabled = !_isEnabled;
      _isError = false;
      _isSuccess = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    
    // Determine the helper text dynamically based on the current use case
    String? errorText = _isError ? 'Oops! This input is invalid.' : null;
    String? successText = _isSuccess ? 'Looks good! Input is valid.' : null;

    return PreviewScaffold(
      title: 'Input - Use Cases',
      children: [
        const PreviewSection('INTERACTIVE DEMO'),
        const Text(
          'This is a single HCraftInput component. Use the buttons below to simulate different use cases.',
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 24),
        
        // The Single Input Component
        SizedBox(
          width: 358,
          child: HCraftInput(
            label: 'Label',
            controller: _controller,
            enabled: _isEnabled,
            hintText: 'Standard Hint Text',
            errorText: errorText,
            successText: successText,
          ),
        ),

        const SizedBox(height: 48),

        // Controls to simulate use cases
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton(
              onPressed: _resetState,
              style: ElevatedButton.styleFrom(
                backgroundColor: (!_isError && !_isSuccess && _isEnabled) ? theme.colorScheme.primary : Colors.grey[300],
                foregroundColor: (!_isError && !_isSuccess && _isEnabled) ? Colors.white : Colors.black,
              ),
              child: const Text('Normal State'),
            ),
            ElevatedButton(
              onPressed: _triggerError,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isError ? Colors.red : Colors.grey[300],
                foregroundColor: _isError ? Colors.white : Colors.black,
              ),
              child: const Text('Simulate Error'),
            ),
            ElevatedButton(
              onPressed: _triggerSuccess,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isSuccess ? Colors.green : Colors.grey[300],
                foregroundColor: _isSuccess ? Colors.white : Colors.black,
              ),
              child: const Text('Simulate Success'),
            ),
            ElevatedButton(
              onPressed: _toggleEnabled,
              style: ElevatedButton.styleFrom(
                backgroundColor: !_isEnabled ? Colors.grey[600] : Colors.grey[300],
                foregroundColor: !_isEnabled ? Colors.white : Colors.black,
              ),
              child: Text(!_isEnabled ? 'Enable Input' : 'Disable Input'),
            ),
          ],
        ),
      ],
    );
  }
}
