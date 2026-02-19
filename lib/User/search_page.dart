import 'package:flutter/material.dart';
import 'package:tal3/User/search_result_page.dart';
import '../app_theme.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  int _selectedPeople = 1;
  int _carType = 4; // 4 or 7 seats
  List<int> _selectedSeats = List.filled(7, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Tal3',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'Roboto',
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // From Field
            _buildTextField('From', Icons.location_on_outlined),
            const SizedBox(height: 16),
            
            // To Field
            _buildTextField('To', Icons.location_on),
            const SizedBox(height: 24),

            // Car Type Selector
            const Text(
              'Car Type',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
                fontFamily: 'Roboto',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildCarTypeButton(
                    '4 Seats',
                    Icons.drive_eta,
                    4,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCarTypeButton(
                    '7 Seats',
                    Icons.airport_shuttle,
                    7,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),

            // Number of People Selector
            const Text(
              'Number of People',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
                fontFamily: 'Roboto',
              ),
            ),
            const SizedBox(height: 12),
            
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(
                _carType,
                (index) {
                  int number = index + 1;
                  bool selected = _selectedPeople == number;
                  return _buildPeopleButton(number, selected);
                },
              ),
            ),

            const SizedBox(height: 24),

            // Seat Selection Section
            const Text(
              'Select Seats',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
                fontFamily: 'Roboto',
              ),
            ),
            const SizedBox(height: 12),

            // Seat selectors for each person
            ...List.generate(
              _selectedPeople,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildSeatCard(
                  index + 1,
                  _selectedSeats[index],
                  (seat) => setState(() => _selectedSeats[index] = seat),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Cost Display
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withOpacity(0.1),
                      AppColors.primary.withOpacity(0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.account_balance_wallet,
                      color: AppColors.primary,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Total Cost:',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textDark,
                        fontFamily: 'Roboto',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${_selectedPeople * 4} JD',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Search Button
            SizedBox(
  width: double.infinity,
  height: 52,
  child: ElevatedButton(
    onPressed: () {
      // Navigate to SearchResultPage when clicked
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SearchResultPage(),
        ),
      );
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    child: const Text(
      'Search for Rides',
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto',
      ),
    ),
  ),
),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        style: const TextStyle(fontSize: 15, fontFamily: 'Roboto'),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 14),
          prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
          suffixIcon: const Icon(Icons.search, color: AppColors.textGrey, size: 20),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          filled: true,
          fillColor: const Color(0xFFFAFAFA),
        ),
      ),
    );
  }

  Widget _buildCarTypeButton(String label, IconData icon, int seats) {
    bool isSelected = _carType == seats;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _carType = seats;
          if (_selectedPeople > seats) {
            _selectedPeople = seats;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE0E0E0),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.textDark,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textDark,
                fontFamily: 'Roboto',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeopleButton(int number, bool selected) {
    return GestureDetector(
      onTap: () => setState(() => _selectedPeople = number),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFE0E0E0),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            '$number',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : AppColors.textDark,
              fontFamily: 'Roboto',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSeatCard(int personNumber, int selectedSeat, Function(int) onSeatSelected) {
    int maxSeats = _carType;
    List<int> allSeats = List.generate(maxSeats, (i) => i + 1);
    List<int> takenSeats = _selectedSeats
        .sublist(0, _selectedPeople)
        .where((seat) => seat != selectedSeat)
        .toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.person,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Person $personNumber',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                  fontFamily: 'Roboto',
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3CD),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Seat $selectedSeat',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Select Seat:',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textGrey,
              fontFamily: 'Roboto',
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: allSeats.map((seat) {
              bool isTaken = takenSeats.contains(seat);
              bool isSelected = seat == selectedSeat;
              
              return GestureDetector(
                onTap: isTaken ? null : () => onSeatSelected(seat),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : isTaken
                            ? Colors.grey.shade300
                            : const Color(0xFFFFF3CD),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : isTaken
                              ? Colors.grey.shade400
                              : const Color(0xFFE0E0E0),
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '$seat',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected
                            ? Colors.white
                            : isTaken
                                ? Colors.grey.shade600
                                : AppColors.textDark,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          if (takenSeats.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Taken',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textGrey,
                    fontFamily: 'Roboto',
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}