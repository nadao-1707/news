import 'package:flutter/material.dart';

abstract class BaseConnector {}

class BaseViewModel<T extends BaseConnector> extends ChangeNotifier {
  T? connector;
}

abstract class BaseView<ST extends StatefulWidget, T extends BaseViewModel>
    extends State<ST>
    implements BaseConnector {
  late T viewModel;

  T initViewModel();

  @override
  void initState() {
    super.initState();
    viewModel=initViewModel();
  }
}
