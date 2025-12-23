import 'package:darkstone/darkstone.dart';

part 'hello.g.dart';

@Darkstone()
class HelloModel {
  final String name;

  HelloModel({required this.name});

  void greet() {
    print('Hello, $name!');
  }
}

void main() {
  final hello = HelloModel(name: 'World');
  print(hello.fieldNames);
  print(hello.fieldValues);
  hello.greet();
}
