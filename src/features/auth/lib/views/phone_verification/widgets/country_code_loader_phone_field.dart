import 'package:flutter/material.dart';
import 'package:location_reader/views/widgets/country_code_loader.dart';

import 'phone_stream_input_field.dart';

class CountryCodeLoaderPhoneField extends StatelessWidget {
  const CountryCodeLoaderPhoneField({super.key});

  @override
  Widget build(BuildContext context) {
    return CountryCodeLoader(
        page: (String code) => PhoneStreamInputField(countryCode: code));
  }
}
