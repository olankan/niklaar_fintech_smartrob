import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/customSnackbar/customSnackbar.widget.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/basic_info.screen.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

class SelectCountryScreen extends StatefulWidget {
  static const path = '/select-country';
  const SelectCountryScreen({super.key});

  @override
  State<SelectCountryScreen> createState() => _SelectCountryScreenState();
}

class _SelectCountryScreenState extends State<SelectCountryScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Country> _allCountries = [];
  List<Country> _filteredCountries = [];
  Country? _selectedCountry;

  @override
  void initState() {
    super.initState();
    // Initialize country list
    _allCountries = CountryService().getAll();
    // Default sort by name? Or maybe keep default order.
    // CountryService usually returns them unsorted or by code.
    // Let's sort alphabetically for better UX.
    _allCountries.sort((a, b) => a.name.compareTo(b.name));
    _filteredCountries = _allCountries;

    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredCountries = _allCountries;
      } else {
        _filteredCountries = _allCountries.where((country) {
          return country.name.toLowerCase().contains(query) ||
              country.countryCode.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _onCountrySelected(Country country) {
    setState(() {
      _selectedCountry = country;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        shadowColor: Colors.white,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        title: SvgPicture.asset(
          // Assuming we might want a smaller logo or the full one.
          // If 'N' logo isn't available, we use full logo or placeholder.
          // Splash used imgFullLogo (246x49). Might be too wide for AppBar title?
          // I'll use it but scale it down or wrap in Container.
          ImageConstant.imgLogo,
          height: 28.h,
          // No color filter needed if it's the colored version used on white splash
        ),
        actions: [
          TextButton(
            onPressed: () => CustomSnackBar.normal(context, 'Coming Soon...'),
            child: Text(
              'Sign In',
              style: AppTextTheme.regular14x4.copyWith(
                color: const Color(
                  0xff00AEEF,
                ), // Light blue color from design/theme?
                // Or maybe primaryColor? Screenshot looks like a lighter blue.
                // Using primaryColor for now to be safe, or a specific blue.
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          8.horizontalSpace,
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              40.verticalSpace,
              Text(
                'Select your country',
                style: AppTextTheme.semiBold20x6.copyWith(
                  color: Colors
                      .black, // or primaryColor? Screenshot looks black/dark
                ),
              ),
              24.verticalSpace,
              // Search Bar
              CustomContainer(
                radius: 8.r,
                backgroundColor: Colors.white,
                borderColor: Color(0xffdadada),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search Country',
                    hintStyle: AppTextTheme.regular14x4.copyWith(
                      color: Colors.black54,
                    ),
                    prefixIcon:
                        _filteredCountries.isNotEmpty &&
                            _searchController.text.isNotEmpty
                        ? Padding(
                            padding: EdgeInsets.only(left: 16.w, right: 8.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _filteredCountries.first.flagEmoji,
                                  style: TextStyle(fontSize: 24.sp),
                                ),
                              ],
                            ),
                          )
                        : null,
                    suffixIcon: Icon(
                      Icons.search,
                      color: const Color(0xff00AEEF), // Blue search icon
                      size: 20.r,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 14.h,
                      horizontal: 16.w,
                    ),
                  ),
                ),
              ),
              24.verticalSpace,
              // Country List
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredCountries.length,
                  itemBuilder: (context, index) {
                    final country = _filteredCountries[index];
                    final isSelected =
                        _selectedCountry?.countryCode == country.countryCode;

                    return CustomContainer(
                      onTap: () => _onCountrySelected(country),
                      // padding removed to fix hit test area
                      backgroundColor: isSelected
                          ? primaryColor.withOpacity(0.05)
                          : Colors.transparent,
                      useInkWell: false,
                      radius: 8.r,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isSelected ? 6.w : 0,
                          vertical: 12.h,
                        ),
                        child: Container(
                          color: Colors
                              .transparent, // Ensure hit test works on full area
                          child: Row(
                            children: [
                              Text(
                                country.flagEmoji,
                                style: TextStyle(fontSize: 24.sp),
                              ),
                              12.horizontalSpace,
                              Expanded(
                                child: Text(
                                  country.name,
                                  style: AppTextTheme.regular14x4.copyWith(
                                    color: Colors.black,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle,
                                  color: primaryColor,
                                  size: 20,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Continue Button
              CustomContainer(
                width: double.infinity,
                height: 56.h,
                backgroundColor: Colors.transparent,
                topMargin: 16.h,
                bottomMargin: 32.h,
                child: ElevatedButton(
                  onPressed: _selectedCountry == null
                      ? null
                      : () {
                          // Logic to proceed with selected country
                          // print('Selected: ${_selectedCountry!.name}');
                          context.push(BasicInfoScreen.path);
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    disabledBackgroundColor: const Color(0xffB5BCC9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Continue',
                    style: AppTextTheme.semiBold16x6.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
