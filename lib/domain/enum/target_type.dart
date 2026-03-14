enum TargetType {
  area(name: "Область под контролем", unit: "км²"),
  distance(name: "Пробежать", unit: "км"),
  time(name: "Пробежать", unit: "ч");

  final String name;
  final String unit;

  const TargetType({required this.name,required this.unit});
}