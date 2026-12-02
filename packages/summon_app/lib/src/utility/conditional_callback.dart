T? callbackIf<T>(bool condition, T callback) {
  return condition ? callback : null;
}
