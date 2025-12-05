import 'package:examino/features/home/controller/HomeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height / 100;
    final w = size.width / 100;

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final exams = controller.examFiltered;

      return CustomScrollView(
        slivers: [
          /// APP BAR
          SliverAppBar(
            pinned: false,
            floating: false,
            snap: false,
            collapsedHeight: 14 * h,
            expandedHeight: 18 * h,
            backgroundColor: Colors.grey.shade900,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              titlePadding: EdgeInsets.only(bottom: 3 * h),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    'Welcome to',
                    style: GoogleFonts.cookie(
                      fontWeight: FontWeight.w300,
                      fontSize: 42,
                      color: Colors.white,
                    ),
                  ),
                  Transform.translate(
                    offset: Offset(0, -10),
                    child: Text(
                      'Examino!',
                      style: GoogleFonts.cookie(
                        fontWeight: FontWeight.w300,
                        fontSize: 33,
                        color: Colors.green.shade500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// SEARCH FIELD
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4 * w, vertical: 2 * h),
              child: searchField(h, w),
            ),
          ),

          /// WHEN NO RESULTS
          if (exams.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  'No exam found',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

          /// LIST OF EXAMS
          if (exams.isNotEmpty)
            SliverList(
              delegate: SliverChildBuilderDelegate(
                childCount: exams.length,
                    (context, index) {
                  final exam = exams[index];
                  return buildExamContainer(
                    h: h,
                    w: w,
                    title: exam.title,
                    description: exam.description,
                    totalQuestion: exam.questions.length.toString(),
                  );
                },
              ),
            ),
        ],
      );
    });
  }

  /// SEARCH FIELD UI
  Widget searchField(double h, double w) {
    return Padding(
      padding: EdgeInsets.only(left: 2*w, right: 2*w),
      child: TextField(
        controller: controller.searchController,
        style: TextStyle(color: Colors.grey.shade700),
        cursorColor: Colors.black,
        decoration: InputDecoration(
          hintText: "Search exam...",
          hintStyle: const TextStyle(color: Colors.black),
          prefixIcon: Icon(Icons.search, color: Colors.green,size: 28,),
          filled: true,
          fillColor: Colors.grey.shade300,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green.shade400),
            borderRadius: BorderRadius.circular(25),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green.shade400, width: 1.6),
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
    );
  }

  /// EXAM CARD
  Widget buildExamContainer({
    required double h,
    required double w,
    required String title,
    required String description,
    required String totalQuestion,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFe8e8e8),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.blue.shade200, blurRadius: 5),
          BoxShadow(color: Colors.green.shade700, blurRadius: 5),
        ],
      ),
      margin: EdgeInsets.symmetric(horizontal: 4 * w, vertical: 1.3 * h),
      padding: EdgeInsets.symmetric(horizontal: 5 * w, vertical: 2 * h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: GoogleFonts.oldStandardTt(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),

          SizedBox(height: 2 * h),
          Text(description, style:  TextStyle(color: Colors.grey.shade700, fontSize: 14)),

          SizedBox(height: 1 * h),
          Row(
            children: [
              Text("Total Questions:", style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
              SizedBox(width: 2 * w),
              Text(totalQuestion, style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
            ],
          ),

          SizedBox(height: 1 * h),
          Row(
            children: [
              Text("Total Time:", style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
              SizedBox(width: 10),
              Text("15 Minutes", style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
            ],
          ),

          SizedBox(height: 2 * h),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Start", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
