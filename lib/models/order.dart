enum OrderStatus {
  newOrder,
  inProgress,
  delivered,
  ready,
  cancelled,
  pending,
  distributing, // Mise en distribution
  postponed, // Reporté
  scheduled, // Programmé
  interested, // Intéressé
  addressChange, // Changement d'adresse
  followUp, // Demande de suivi
  doubleOrder, // Double Commande
  damaged, // Endommagé
  wrongLocation, // Faux Destination
  outOfZone, // Hors zone
  unreachable, // Injoignable
  noAnswer, // Pas de réponse
  returned, // Retourné
  refused, // Refusé
}

class Order {
  final String id;
  final String customerName;
  final String address;
  final double amount;
  final OrderStatus status;
  final DateTime time;
  final String? customerPhone;
  final String? vendorName;
  final String? vendorPhone;
  final String? vendorAddress;
  final String? productName;

  Order({
    required this.id,
    required this.customerName,
    required this.address,
    required this.amount,
    required this.status,
    required this.time,
    this.customerPhone,
    this.vendorName,
    this.vendorPhone,
    this.vendorAddress,
    this.productName,
  });
}
