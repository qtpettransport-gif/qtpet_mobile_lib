String getNameForImg(String name) {
  return name.split(' ').map((e) => getFirstLatter(e)).join();
}
String getFirstLatter(String? value) {
  return value?.padLeft(1, ' ').substring(0, 1).toUpperCase() ?? '';
}

