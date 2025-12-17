import 'package:mobx/mobx.dart';

part 'search_results_controller.g.dart';

class SearchResultsController = SearchResultsControllerBase
    with _$SearchResultsController;

abstract class SearchResultsControllerBase with Store {}
