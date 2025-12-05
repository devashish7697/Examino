import 'package:examino/features/profile/controller/ProfileController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class ProfileScreen extends GetView<ProfileController>{

  //final controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height / 100;
    final w = size.width / 100;

    return SafeArea(
      child: Stack(
        children: [

          //Full Body Container
          Container(
            width: 100*w,
            height: 100*h,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              shape: BoxShape.rectangle,
            ),
            child: Stack(
              children: [

             // Top Part
              Container(
              width: 100*w,
              height: 32*h,
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                shape: BoxShape.rectangle,
              ),
              child: Stack(
                children: [
                  
                  Positioned(
                    top: 2*h,
                    left: 3*w,
                    child: Icon(Icons.arrow_back, color: Colors.white, size: 30,),
                  ),

                  Positioned(
                    top: 3*h,
                    left: 44*w,
                    child: Text(
                      'Profile',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 2*h,
                    right: 4*w,
                    child: Icon(Icons.search_outlined, color: Colors.white, size: 35,),
                  ),

                  // photo
                  Positioned(
                    top: 9*h,
                    left: 36*w,
                      child: Obx(() {
                          return Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.transparent,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.shade300,
                                    blurStyle: BlurStyle.outer,
                                    blurRadius: 10,
                                  )
                                ]
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(100)),
                              child: (controller.isLoading.value)
                              ? Center(child: (CircularProgressIndicator(color: Colors.white,)))
                              : ( controller.profile.value != null ?
                              Image.file(
                                controller.profile.value!,
                                fit: BoxFit.cover,
                                height: 14*h,
                                width: 30*w,
                              ) :
                              Image.asset(
                                'assets/profile/dp.jpg',
                                fit: BoxFit.cover,
                                height: 15*h,
                              )
                              ),
                            ),
                          );
                        })
                  ),

                  Positioned(
                      bottom: 9*h,
                      right: 37*w,
                      child: InkWell(
                        onTap: () {
                          buildImagePickerBottomSheet(context);
                        },
                          child: Icon(Icons.camera_alt_rounded, size: 32, color: Colors.green.shade200,)
                      ),
                  ),

                  Positioned(
                    bottom: 5*h,
                    right: 3*w,
                    child: Row(
                      children: [
                        Text('Logout',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                        ),

                        IconButton(
                            onPressed: controller.isLoading.value ? null : (){
                              controller.logout();
                            },
                            icon: Icon(Icons.logout,
                            size: 27,
                            color: Colors.green.shade300,
                            )
                        ),

                      ],
                    )
                  ),


                ],
              ),
              ),


              // Bottom Part
              Positioned(
                top: 28*h,
                bottom: 0,
                child: Container(
                    width: 100*w,
                    //height: 30*h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))
                    ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 3*h,),

                      Expanded(
                        child: Obx(() {
                          final user = controller.user.value;
                        
                          if(user == null) {
                            return Center(child: CircularProgressIndicator());
                          }
                        
                          return ListView(
                            scrollDirection: Axis.vertical,
                            padding: EdgeInsets.only(left: 10*w, right: 7*w),
                            children: [

                              SizedBox(height: 0.5*h,),

                              Center(
                                child: Text('Profile Details',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                                ),
                              ),

                              SizedBox(height: 3*h,),

                              SizedBox(
                                height: 9*h,
                                child: buildListItem(
                                    icon: Icon(Icons.numbers_outlined, color: Colors.black,),
                                    title: 'User ID',
                                    value: controller.user.value!.id.toString(),
                                  w: w,
                                  h: h,
                                ),
                              ),

                              SizedBox(height: 2*h,),

                              SizedBox(
                                height: 9*h,
                                child: buildListItem(
                                  icon: Icon(Icons.person_outline, color: Colors.black,),
                                  title: 'Name',
                                  value: controller.user.value!.name,
                                  w: w,
                                  h: h,
                                ),
                              ),

                              SizedBox(height: 2*h,),

                              SizedBox(
                                height: 9*h,
                                child: buildListItem(
                                  icon: Icon(Icons.person_pin_circle_outlined, color: Colors.black,),
                                  title: 'Username',
                                  value: controller.user.value!.username,
                                  w: w,
                                  h: h,
                                ),
                              ),

                              SizedBox(height: 2*h,),

                              SizedBox(
                                height: 9*h,
                                child: buildListItem(
                                  icon: Icon(Icons.email_outlined, color: Colors.black,),
                                  title: 'Email',
                                  value: controller.user.value!.email,
                                  w: w,
                                  h: h,
                                ),
                              ),

                            ],
                          );


                        }),
                      ),

                    ],
                  ),
                ),
              ),

              ],
            ),
          ),
          // Bottom Section
        ],
      ),
    );
  }

  Widget buildListItem({
    required Icon icon,
    required String title,
    required String value,
    required double w,
    required double h
  }){
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Colors.grey.shade400,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      surfaceTintColor: Colors.grey.shade500,
      shadowColor: Colors.green.shade200,
      elevation: 0.5,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.only(left: 7*w, top: 1*h, right: 8*w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: EdgeInsets.only(top: 1*h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  icon,

                  SizedBox(width: 5*w,),

                  Text(title,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(width: 41*w,),

                  // Icon(
                  //   Icons.check_circle_rounded,
                  //   size: 20,
                  //   color: Colors.green,
                  // ),

                ],
              ),
            ),

                Padding(
                  padding: EdgeInsets.only(left: 9*w,),
                  child: Text(value,
                    style: TextStyle(
                      color: Colors.green.shade400,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

          ],
        ),
      ),
    );
  }

  // bottom sheet for profile
  void buildImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.grey.shade900,
        elevation: 10,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: Colors.white38,
          ),
          borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(24)),
        ),
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.photo_library, color: Colors.green),
                  title: Text(
                      'Pick from Gallery',
                      style: TextStyle(
                          color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                      )),
                  onTap: () {
                    controller.pickFromGallery();
                    Get.back();
                  },
                ),
                ListTile(
                  leading: Icon(Icons.camera_alt, color: Colors.green),
                  title: Text(
                      'Open Camera',
                      style: TextStyle(
                          color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                      )),
                  onTap: () {
                    controller.pickFromCamera();
                    Get.back();
                  },
                ),
                ListTile(
                  leading: Icon(Icons.cancel, color: Colors.green),
                  title: Text(
                      'Remove Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                      )),
                  onTap: () {
                    controller.deleteProfile();
                    Get.back();
                  },
                ),
              ],
            ),
          );
        }
    );
  }


}