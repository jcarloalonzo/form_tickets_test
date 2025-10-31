import 'package:form_prueba/app/data/datasources/form_datasource_impl.dart';
import 'package:form_prueba/app/data/repositories/form_repository_impl.dart';
import 'package:form_prueba/app/domain/datasources/form_datasource.dart';
import 'package:form_prueba/app/domain/repository/form_repository.dart';
import 'package:form_prueba/app/domain/usecase/create_ticket_usecase.dart';
import 'package:form_prueba/app/domain/usecase/get_tickets_usecase.dart';
import 'package:form_prueba/app/presentation/blocs/form/form_cubit.dart';
import 'package:form_prueba/app/presentation/blocs/tickets/tickets_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
Future<void> init() async {
  //* Cubits
  getIt.registerFactory(() => FormCubit(createTicketUsecase: getIt()));
  getIt.registerFactory(() => TicketsCubit(getTicketsUsecase: getIt()));

  //* Usecases
  getIt.registerLazySingleton(() => CreateTicketUsecase(repository: getIt()));
  getIt.registerLazySingleton(() => GetTicketsUsecase(repository: getIt()));

  //* Repositories
  getIt.registerLazySingleton<FormRepository>(
    () => FormRepositoryImpl(datasource: getIt()),
  );
  // * Datasources

  getIt.registerLazySingleton<FormDatasource>(() => FormDatasourceImpl());
}
