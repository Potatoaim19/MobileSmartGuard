class CounterProvider extend ChangdeNotifier{
  int count = 0;
}

void increase(){
  count ++;
  notifyListeners();
}
