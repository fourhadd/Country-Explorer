// features/country/presentation/widgets/country_info_section.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/country_entity.dart';
import 'info_tile_item.dart';

class CountryInfoSection extends StatelessWidget {
  final CountryEntity country;
  const CountryInfoSection({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    final formattedPopulation = NumberFormat.decimalPattern().format(
      country.population,
    );

    final capitalText = country.capitals.isNotEmpty
        ? country.capitals.first
        : 'N/A';
    final languagesText = country.languages.isNotEmpty
        ? country.languages.values.join(', ')
        : 'N/A';

    return Column(
      children: [
        InfoTileItem(
          icon: Icons.location_city_rounded,
          title: 'CAPITAL',
          value: capitalText,
        ),
        InfoTileItem(
          icon: Icons.people_alt_rounded,
          title: 'POPULATION',
          value: formattedPopulation,
        ),
        InfoTileItem(
          icon: Icons.public_rounded,
          title: 'REGION',
          value: country.region,
          subText: country.subregion,
        ),
        InfoTileItem(
          icon: Icons.translate_rounded,
          title: 'LANGUAGES',
          value: languagesText,
        ),
        InfoTileItem(
          icon: Icons.tag_rounded,
          title: 'COUNTRY CODES',
          value: 'CCA2: ${country.cca2}  |  CCA3: ${country.cca3}',
        ),
      ],
    );
  }
}
