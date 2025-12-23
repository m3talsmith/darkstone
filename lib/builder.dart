import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:analyzer/dart/element/element.dart';
import 'darkstone.dart';

class DarkstoneGenerator extends GeneratorForAnnotation<Darkstone> {
  @override
  String generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) {
    if (element is! ClassElement) {
      return '';
    }

    final className = element.name;
    final fieldNames = element.fields
        .where((field) => !field.isStatic)
        .map((field) => field.name)
        .toList();
    String fieldsMap = '{';
    for (final field in element.fields.where((field) => !field.isStatic)) {
      if (field.name == null) continue;
      fieldsMap += ''''${field.name!}': ${field.name!},''';
    }
    fieldsMap += '}';

    return '''
      extension _\$${className}Darkstone on $className {
        Map<String, dynamic> get toMap => $fieldsMap;
        static $className fromMap(Map<String, dynamic> map) => $className(${fieldNames.map((name) => '''$name: map['$name']''').join(', ')});
        List<String> get fieldNames => toMap.keys.toList();
        List<dynamic> get fieldValues => toMap.values.toList();
      }
    ''';
  }
}

Builder darkstoneBuilder(BuilderOptions _) =>
    PartBuilder([DarkstoneGenerator()], '.g.dart');
