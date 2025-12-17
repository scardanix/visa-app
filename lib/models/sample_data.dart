import 'country.dart';

const featuredCountries = <Country>[
  Country(
    name: 'Turkey',
    flag: '🇹🇷',
    description: 'Tourist and business visa support with checklist and tracking.',
    visaTypes: ['Tourist', 'Business', 'Student'],
    requirements: ['Passport', 'Photo', 'Application form', 'Bank statement'],
    processingTime: '5–10 days',
  ),
  Country(
    name: 'Germany',
    flag: '🇩🇪',
    description: 'Schengen visa guidance and documents preparation flow.',
    visaTypes: ['Schengen', 'Business'],
    requirements: ['Passport', 'Insurance', 'Hotel booking', 'Flight reservation'],
    processingTime: '10–15 days',
  ),
  Country(
    name: 'USA',
    flag: '🇺🇸',
    description: 'B1/B2 application steps, profile, and appointment checklist.',
    visaTypes: ['B1/B2', 'Student (F1)'],
    requirements: ['Passport', 'DS-160', 'Photo', 'Fee payment'],
    processingTime: 'Varies',
  ),
];
