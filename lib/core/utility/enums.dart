enum ProductOptions { type, size, color }

enum ProductLogoOptions { type, size }

enum StatusOrder { processing, shipped, delivered, canceled }

// ignore: constant_identifier_names
enum PaymentStatus { Paid, Unpaid } // تم التحاسب او لم يتم التحاسب للطلب

enum PaymentMode { cod, card }
// cod # الدفع عند التوصيل cash on deliver
// 'card'  الدفع الالكتروني

StatusOrder? statusFromString(String value) {
  return StatusOrder.values.firstWhere(
    (e) => e.name == value,
    orElse: () => StatusOrder.processing, // أو null حسب الحالة
  );
}
