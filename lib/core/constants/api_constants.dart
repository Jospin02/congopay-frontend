class ApiConstants {
  // ⚠️ Remplace par TON IP locale (résultat de ipconfig)
  static const String baseUrl = 'http://192.168.1.139:3000/api/v1';

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String me = '/auth/me';

  // Wallets
  static const String walletMe = '/wallets/me';
  static const String walletCredit = '/wallets/credit';

  // Transactions
  static const String transfer = '/transactions/transfer';
  static const String history = '/transactions/history';

  // QR Codes
  static const String qrcodes = '/qrcodes';
  static const String qrcodePay = '/qrcodes/pay';

  // Merchants
  static const String merchants = '/merchants';
  static const String merchantMe = '/merchants/me';
}
