abstract class DiContainer {
  void inject() {
    injectStorage();
    injectRepository();
    injectUseCase();
    injectBloc();
  }

  void injectRepository(){}
  void injectUseCase(){}
  void injectStorage(){}
  void injectBloc(){}
}