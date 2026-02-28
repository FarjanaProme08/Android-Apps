import 'package:flutter/material.dart';
import '../model/change_calculator.dart';
import '../styles/sizes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _enteredAmount = "0";
  Map<int, int> _change = ChangeCalculator.calculate(0);

  void _onKeyPress(String value) {
    setState(() {
      if (value == "CLEAR") {
        _enteredAmount = "0";
      } else {
        // Requirement: Append digits from the right (e.g., 2 -> 23 -> 234)
        _enteredAmount = (_enteredAmount == "0") ? value : _enteredAmount + value;
      }
      _change = ChangeCalculator.calculate(int.parse(_enteredAmount));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("VangtiChai"),
        backgroundColor: Colors.teal,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          return (orientation == Orientation.portrait)
              ? _buildPortraitLayout()
              : _buildLandscapeLayout();
        },
      ),
    );
  }

  Widget _buildPortraitLayout() {
    return Column(
      children: [
        _buildAmountHeader(),
        Expanded(
          child: Row(
            children: [
              SizedBox(width: Sizes.sideSpacingPortrait), // Extra space on the left for better aesthetics
              Expanded(flex: 2, child: _buildChangeList()),
              Expanded(flex: 3, child: _buildKeypad()),
              SizedBox(width: Sizes.sideSpacingPortrait), // Extra space on the right for better aesthetics
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout() {
    return Column(
      children: [
        _buildAmountHeader(),
        Expanded(
          child: Row(
            children: [
              SizedBox(width: Sizes.sideSpacingLandscapeLeft), // Extra space on the left for better aesthetics
              Expanded(child: _buildChangeList(isLandscape: true)),
              const VerticalDivider(width: 1),
              Expanded(child: _buildKeypad(isLandscape: true)),
              SizedBox(width: Sizes.sideSpacingLandscapeRight), // Extra space on the right for better aesthetics
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAmountHeader() {
    return Container(
      padding: EdgeInsets.all(Sizes.paddingLarge),
      alignment: Alignment.center,
      child: Text(
        "Taka: $_enteredAmount",
        style: TextStyle(fontSize: Sizes.headerFontSize, fontWeight: FontWeight.bold,),
      ),
    );
  }

  Widget _buildChangeList({bool isLandscape = false}) {
    return ListView(
      padding: EdgeInsets.all(Sizes.paddingSmall),
      children: ChangeCalculator.notes.map((note) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Text(
            "$note : ${_change[note]}",
            style: TextStyle(
              fontSize: isLandscape ? Sizes.listFontSizeLandscape : Sizes.listFontSizePortrait,
              fontFamily: 'monospace',
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildKeypad({bool isLandscape = false}) {
    // Numeric keys laid out in a grid; CLEAR stays beside 0 on the bottom row.
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(Sizes.paddingSmall),
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isLandscape ? 4 : 3,
              childAspectRatio: isLandscape ? Sizes.aspectRatioLandscape : Sizes.aspectRatioPortrait,
              crossAxisSpacing: Sizes.gridSpacing,
              mainAxisSpacing: Sizes.gridSpacing,
            ),
            itemCount: 9,
            itemBuilder: (context, index) {
              final key = (index + 1).toString();
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[200],
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sizes.borderRadius)),
                ),
                onPressed: () => _onKeyPress(key),
                child: Text(key, style: TextStyle(fontSize: Sizes.buttonFontSize)),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.all(Sizes.paddingSmall),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sizes.borderRadius)),
                    padding: EdgeInsets.symmetric(vertical: Sizes.buttonVerticalPadding),
                  ),
                  onPressed: () => _onKeyPress('0'),
                  child: Text('0', style: TextStyle(fontSize: Sizes.buttonFontSize)),
                ),
              ),
              SizedBox(width: Sizes.gridSpacing),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sizes.borderRadius)),
                    padding: EdgeInsets.symmetric(vertical: Sizes.buttonVerticalPadding),
                  ),
                  onPressed: () => _onKeyPress('CLEAR'),
                  child: Text('CLEAR', style: TextStyle(fontSize: Sizes.buttonFontSize)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}