import 'package:client/app/di/init_di.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';


final locator = GetIt.instance;

@InjectableInit(
  initializerName: 'init', 
  preferRelativeImports: true,
  asExtension: true,
)
void configureDependencies(String env) => locator.init(environment: env);