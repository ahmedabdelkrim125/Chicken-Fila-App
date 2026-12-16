class ReceiptLine {
  final int quantity;
  final String name;
  final String options;
  final int total;

  const ReceiptLine({
    required this.quantity,
    required this.name,
    required this.options,
    required this.total,
  });
}

class OrderReceipt {
  final String id;
  final DateTime createdAt;
  final List<ReceiptLine> lines;
  final int total;
  final String customer;
  final String phone;
  final String destination;
  final String payment;

  const OrderReceipt({
    required this.id,
    required this.createdAt,
    required this.lines,
    required this.total,
    required this.customer,
    required this.phone,
    required this.destination,
    required this.payment,
  });

  int get itemCount => lines.fold(0, (sum, line) => sum + line.quantity);

  String get formattedDate {
    String two(int value) => value.toString().padLeft(2, '0');
    final d = createdAt;
    return '${two(d.day)}/${two(d.month)}/${d.year} · ${two(d.hour)}:${two(d.minute)}';
  }
}
