const String version = '0.0.1';

void main() async {
  var a = "hello world";
  var b = 123;
  var c = "sigma";
  print(a + ' ' + b.toString() + ' ' + c);

  print("1+1=${1+1}");

  String? d = "123";
  print(d);

  String? e = null;
  var f = "sigma";

  var g = e ?? f;

  print("abcd ${g}");

  print("fetching user order...");
  fetchUserOrder().then((order) {
    print("your order is : $order ...");
  });

  BankAccount account = BankAccount();
  print("Initial balance: ${account.balance}");

}

Future<String> fetchUserOrder() async {
  return await Future.delayed(Duration(seconds: 1), () => 'latte');
}

class BankAccount {
  double _balance = 0;

  set balance(double amount) {
    if (amount < 0) {
      throw ArgumentError("Balance cannot be negative");
    }
    _balance = amount;
  }

  double get balance => _balance;


}