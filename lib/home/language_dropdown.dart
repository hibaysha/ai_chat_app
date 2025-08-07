import 'package:flutter/material.dart';

class LanguageDropdown extends StatefulWidget {
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final double? width;
  final double? height;

  const LanguageDropdown({
    Key? key,
    this.initialValue,
    this.onChanged,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  _LanguageDropdownState createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<LanguageDropdown> {
  late String selectedLanguage;
  final List<String> languages = ['English', 'Hindi', 'Arabic'];
  bool isDropdownOpen = false;

  @override
  void initState() {
    super.initState();
    selectedLanguage = widget.initialValue ?? 'English';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              isDropdownOpen = !isDropdownOpen;
            });
          },
          child: Container(
            height: widget.height ?? 48,
            width: widget.width ?? 200,
            decoration: BoxDecoration(
              color: Colors.grey[600],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey[400]!),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.language, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      selectedLanguage,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Icon(
                  isDropdownOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.white,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
        if (isDropdownOpen)
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: widget.width ?? 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children:
                  languages.map((language) {
                    bool isSelected = language == selectedLanguage;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedLanguage = language;
                          isDropdownOpen = false;
                        });
                        widget.onChanged?.call(language);
                      },
                      child: Container(
                        height: widget.height ?? 48,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              isSelected
                                  ? Colors.grey[100]
                                  : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            language,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),
      ],
    );
  }
}
