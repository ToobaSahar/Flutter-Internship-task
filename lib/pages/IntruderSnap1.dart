import 'package:flutter/material.dart';
import '../widgets/custom_pattern_lock.dart';
import 'IntruderSnap2.dart';
import 'SecretLibrary.dart';

class LockScreenSetup extends StatefulWidget {
  final bool cameFromPrivateVault;

  const LockScreenSetup({Key? key, this.cameFromPrivateVault = false}) : super(key: key);

  @override
  State<LockScreenSetup> createState() => _LockScreenSetupState();
}

class _LockScreenSetupState extends State<LockScreenSetup> {
  List<int> _pattern = [];

  void _onPatternCompleted(List<int> pattern) {
    if (pattern.length < 2) return;

    setState(() {
      _pattern = pattern;
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      if (widget.cameFromPrivateVault) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => SecretLibraryPage(cameFromLockScreen: true),
          ),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const IntruderSnapsGalleryPage(showDialogOnStart: true),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            const Text(
              'App Lock',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ],
        ),
        leadingWidth: 120,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Image.asset('assets/images/padlock.png', width: 60, height: 60),
                    const SizedBox(height: 20),
                    const Text(
                      'Draw Your Pattern',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 50),
                    Expanded(
                      child: Center(
                        child: SizedBox(
                          width: 300,
                          height: 300,
                          child: CustomPatternLock(
                            selectedColor: Colors.white,
                            notSelectedColor: Colors.white,
                            onInputComplete: _onPatternCompleted,
                            dimension: 3,
                            pointRadius: 14.0,
                            relativePadding: 0.3,
                            showInput: true,
                            fillPoints: true,
                            lineWidth: 8.0,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: SizedBox(
                        width: 211,
                        height: 62,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => PasswordLockScreen(
                                  cameFromPrivateVault: widget.cameFromPrivateVault,
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            'Pin Password',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class PasswordLockScreen extends StatefulWidget {
  final bool cameFromPrivateVault;

  const PasswordLockScreen({Key? key, this.cameFromPrivateVault = false}) : super(key: key);

  @override
  State<PasswordLockScreen> createState() => _PasswordLockScreenState();
}

class _PasswordLockScreenState extends State<PasswordLockScreen> {
  String enteredPin = '';

  void _onKeyboardTap(String value) {
    if (enteredPin.length < 4) {
      setState(() {
        enteredPin += value;
      });

      if (enteredPin.length == 4) {
        Future.delayed(const Duration(milliseconds: 200), _validatePin);
      }
    }
  }

  void _validatePin() {
    if (enteredPin.length == 4) {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (widget.cameFromPrivateVault) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => SecretLibraryPage(cameFromLockScreen: true),
            ),
          );
        } else {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const IntruderSnapsGalleryPage(showDialogOnStart: true),
            ),
          );
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a 4-digit PIN')),
      );
    }
  }

  void _deletePin() {
    if (enteredPin.isNotEmpty) {
      setState(() {
        enteredPin = enteredPin.substring(0, enteredPin.length - 1);
      });
    }
  }

  Widget _buildPinDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        return Container(
          width: 20,
          height: 20,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: i < enteredPin.length ? Colors.white : Colors.transparent,
            border: Border.all(color: Colors.white, width: 2),
          ),
        );
      }),
    );
  }

  Widget _buildNumberButton(String number) {
    return GestureDetector(
      onTap: () => _onKeyboardTap(number),
      child: SizedBox(
        width: 80,
        height: 80,
        child: Center(
          child: Text(
            number,
            style: const TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('App Lock', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),

      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Enter PIN',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Image.asset('assets/images/padlock.png', width: 50, height: 50),
                    const SizedBox(height: 10),
                    const Text(
                      'Enter your 4-digit PIN',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 25),
                    _buildPinDots(),
                    const SizedBox(height: 30),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var row in [
                            ['1', '2', '3'],
                            ['4', '5', '6'],
                            ['7', '8', '9'],
                            ['', '0', '⌫']
                          ])
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: row.map((value) {
                                if (value == '') return const SizedBox(width: 80, height: 80);
                                if (value == '⌫') {
                                  return GestureDetector(
                                    onTap: _deletePin,
                                    child: const SizedBox(
                                      width: 80,
                                      height: 80,
                                      child: Center(
                                        child: Icon(Icons.backspace_outlined, color: Colors.white, size: 32),
                                      ),
                                    ),
                                  );
                                }
                                return _buildNumberButton(value);
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: SizedBox(
                        width: 200,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => LockScreenSetup(
                                  cameFromPrivateVault: widget.cameFromPrivateVault,
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            'Use Pattern',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

}
