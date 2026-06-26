import '../models/card_on_file.dart';

final mockCards = <CardOnFile>[
  CardOnFile(
    id: 'card_001',
    last4: '4821',
    brand: 'visa',
    bankName: 'TD Bank',
    activeSubCount: 9,
    monthlyTotalCad: 249.93,
    linkedAt: DateTime(2020, 3, 15),
  ),
  CardOnFile(
    id: 'card_002',
    last4: '3310',
    brand: 'mastercard',
    bankName: 'RBC',
    activeSubCount: 3,
    monthlyTotalCad: 42.98,
    linkedAt: DateTime(2022, 1, 10),
  ),
];
