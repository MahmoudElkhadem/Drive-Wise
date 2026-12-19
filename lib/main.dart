import 'package:cars/core/utils/app_color.dart';
import 'package:cars/core/utils/app_route.dart';
import 'package:cars/core/utils/language_cubit.dart';
import 'package:cars/features/home/home_screen.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/data/data_sources/inspection_local_data_source.dart';
import 'package:cars/features/inspection/data/repository/inspection_repository_impl.dart';
import 'package:cars/features/inspection/ui/car_inspection.dart';
import 'package:cars/features/inspection/ui/inspection_screen.dart';
import 'package:cars/features/intro/intro_screen.dart';
import 'package:cars/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getApplicationDocumentsDirectory()).path,
    ),
  );
  runApp(const Cars());
}

class Cars extends StatelessWidget {
  const Cars({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LanguageCubit>( create: (_) => LanguageCubit()),
        BlocProvider<InspectionCubit>(create: (_) => InspectionCubit(
            repository: InspectionRepositoryImpl(
                localDataSource: InspectionLocalDataSource()
            )
        )
        )
      ],
      child: ScreenUtilPlusInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return BlocBuilder<LanguageCubit, Locale?>(
            builder: (context, locale) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Drive Wise',
                locale: locale,
                supportedLocales: const [
                  Locale('en'),
                  Locale('ar'),
                ],
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                theme: ThemeData(
                  canvasColor: AppColor.black,
                  scaffoldBackgroundColor: AppColor.black,
                  primaryColor: AppColor.lightGreen,
                  colorScheme: const ColorScheme.dark(
                    surface: Colors.black,
                  ),
                ),
                initialRoute: AppRoute.introScreen,
                routes: {
                  AppRoute.introScreen: (context) => IntroScreen(),
                  AppRoute.homeScreen: (context) => HomeScreen(),
                  AppRoute.carInspectionScreen: (context) => CarInspection(),
                  AppRoute.inspectionScreen: (context) => InspectionScreen(),
                },
              );
            },
          );
        },
      ),
    );
  }
}