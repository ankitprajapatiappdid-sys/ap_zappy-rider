import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpInputWidget extends StatefulWidget {
  final int otpLength;

  const OtpInputWidget({
    Key? key,
    required this.otpLength,
  }) : super(key: key);

  @override
  _OtpInputWidgetState createState() => _OtpInputWidgetState();
}

class _OtpInputWidgetState extends State<OtpInputWidget> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  List<String> _otpDigits = [];

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.otpLength,
          (index) => TextEditingController(),
    );
    _focusNodes = List.generate(
      widget.otpLength,
          (index) => FocusNode(),
    );
    _otpDigits = List.generate(widget.otpLength, (index) => '');
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.length == 1) {
      _otpDigits[index] = value;
      if (index < widget.otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (value.isEmpty && index > 0) {
      _otpDigits[index] = '';
      _focusNodes[index - 1].requestFocus();
    } else if (value.isEmpty && index == 0) {
      _otpDigits[index] = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(widget.otpLength, (index) {
        return SizedBox(
          width: 50,
          child: TextFormField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            inputFormatters: [
              LengthLimitingTextInputFormatter(1),
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              counterText: "", // Hide the default character counter
            ),
            onChanged: (value) => _onChanged(value, index),
          ),
        );
      }),
    );
  }
}