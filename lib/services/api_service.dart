import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';
class ApiService {
static const String baseUrl =
"https://localhost:7030/api/Productos";
Future<List<Producto>> getAll() async {
final res = await
http.get(Uri.parse(baseUrl));
if (res.statusCode == 200) {
final list = jsonDecode(res.body) as List;
return list.map((e) =>
Producto.fromJson(e)).toList();
}
throw Exception("GET falló:
${res.statusCode}");
}
Future<Producto> create(String nombre, double precio, int stock) async {
final res = await http.post(
Uri.parse(baseUrl),
headers: {"Content-Type": "application/json"},
body: jsonEncode({"id": 0, "nombre": nombre, "precio": precio, "stock": stock}),
);
if (res.statusCode == 201) {
return Producto.fromJson(jsonDecode(res.body));
}
throw Exception("POST falló: ${res.statusCode} ${res.body}");
}
Future<void> update(Producto p) async {
final res = await http.put(
Uri.parse("$baseUrl/${p.id}"),
headers: {"Content-Type": "application/json"},
body: jsonEncode(p.toJson()),
);
if (res.statusCode != 204) {
throw Exception("PUT falló: ${res.statusCode} ${res.body}");
}
}
Future<void> delete(int id) async {
final res = await http.delete(Uri.parse("$baseUrl/$id"));
if (res.statusCode != 204) {
throw Exception("DELETE falló: ${res.statusCode} ${res.body}");
}
}
}