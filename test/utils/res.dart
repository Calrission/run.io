import 'dart:convert';
import 'dart:io';

Future<String> openRes(String fileName) async {
  final file = File('test/mock/res/$fileName');
  final text = file.readAsString();
  return text;
}

Future<dynamic> openJsonRes(String fileName) async {
  final text = await openRes(fileName);
  final obj = jsonDecode(text);
  return obj;
}