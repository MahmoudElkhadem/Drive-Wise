import 'package:cars/core/utils/app_color.dart';
import 'package:cars/core/widgets/car_card.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/cubit/inspection_state.dart';
import 'package:cars/features/save/save_inspection_details.dart';
import 'package:cars/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SaveScreen extends StatefulWidget {
  const SaveScreen({super.key});

  @override
  State<SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends State<SaveScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InspectionCubit>().loadAllInspections();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          SliverAppBar(
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            pinned: true,
            floating: false,
            snap: false,
            backgroundColor: AppColor.black,
            title: DoubleText(
              largeText: AppLocalizations.of(context)!.savedCars,
              smallText: AppLocalizations.of(context)!.yourFavoriteCarsAllInOnePlace,
            ),
          ),

          // Saved Cars
          SliverToBoxAdapter(
            child: Column(
              spacing: 20.w,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10.h),

                Text(
                    AppLocalizations.of(context)!.yourCollection,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColor.white,
                      fontSize: 18,
                    ),
                  ),

                CarCard(),
                CarCard(),
              ],
            ),
          ),

          // Saved Inspections
          SliverToBoxAdapter(
            child: SizedBox(height: 30.h),
          ),

          SliverToBoxAdapter(
            child: Text(
              'Saved Inspections',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColor.white,
                fontSize: 18,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: 15.h),
          ),

          BlocBuilder<InspectionCubit, InspectionState>(
            builder: (context, state) {
              if (state.status == InspectionStatus.loading &&
                  state.inspections.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (state.status == InspectionStatus.error &&
                  state.inspections.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Text(
                      state.errorMessage ?? 'Something went wrong',
                      style: TextStyle(color: AppColor.white),
                    ),
                  ),
                );
              }

              if (state.inspections.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 25.h),
                      child: Text(
                        'No saved inspections yet',
                        style: TextStyle(
                          color: AppColor.lightGrey,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final inspection = state.inspections[index];

                    final date = inspection.createdAt
                        .toLocal()
                        .toString()
                        .split('.')
                        .first;

                    return InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SaveInspectionDetails(
                              inspection: inspection,
                              onDelete: () async {
                                await context
                                    .read<InspectionCubit>()
                                    .deleteInspection(inspection.id);

                                if (context.mounted) {
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          ),
                        );
                      },
                      child: Card(
                        color: AppColor.darkGrey,
                        margin: EdgeInsets.only(bottom: 12.h),
                        child: Padding(
                          padding: EdgeInsets.all(15.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Car Inspection',
                                    style: TextStyle(
                                      color: AppColor.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    '${(inspection.progress * 100).round()}%',
                                    style: TextStyle(
                                      color: AppColor.lightGreen,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 8.h),

                              Text(
                                date,
                                style: TextStyle(
                                  color: AppColor.lightGrey,
                                  fontSize: 12,
                                ),
                              ),

                              SizedBox(height: 12.h),

                              LinearProgressIndicator(
                                value: inspection.progress,
                                backgroundColor: AppColor.black,
                                valueColor: AlwaysStoppedAnimation(
                                  AppColor.lightGreen,
                                ),
                                minHeight: 7.h,
                                borderRadius: BorderRadius.circular(10.r),
                              ),

                              SizedBox(height: 12.h),

                              Text(
                                'Overall Score: '
                                    '${inspection.overallScore?.round()}%',
                                style: TextStyle(
                                  color: AppColor.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: state.inspections.length,
                ),
              );
            },
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: 20.h),
          ),
        ],
      ),
    );
  }
}
