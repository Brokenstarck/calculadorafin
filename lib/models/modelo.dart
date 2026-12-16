class ExchangeRate {
  final String date;
  final String base;
  final String quote;
  final double rate;

  ExchangeRate({
    required this.date,
    required this.base,
    required this.quote,
    required this.rate,
  });

  // Convierte el JSON recibido en un objeto ExchangeRate.
  factory ExchangeRate.fromJson(Map<String, dynamic> json) {
    return ExchangeRate(
      date: json['date'],
      base: json['base'],
      quote: json['quote'],
      rate: (json['rate'] as num).toDouble(),
    );
  }
}
