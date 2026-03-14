enum TargetTimeType {
  common(name: "Общая"), daily(name: "Ежедневная");

  final String name;

  const TargetTimeType({required this.name});
}