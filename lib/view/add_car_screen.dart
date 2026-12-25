import 'dart:io';

import 'package:car_store/core/api/token_manager.dart';
import 'package:car_store/cubit/sale_cubit.dart';
import 'package:car_store/cubit/store_cubit.dart';
import 'package:car_store/view/notification_screen.dart';
import 'package:car_store/widget/custom_material_button.dart';
import 'package:car_store/widget/custom_text_field.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddCarScreen extends StatefulWidget {
  const AddCarScreen({super.key});

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  TextEditingController brand = TextEditingController();
  TextEditingController model = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController year = TextEditingController();
  TextEditingController carRegistrationNumber = TextEditingController();
  TextEditingController colors = TextEditingController();
  TextEditingController fuelType = TextEditingController();
  TextEditingController capacity = TextEditingController();
  TextEditingController engineOutput = TextEditingController();
  TextEditingController maxSpeed = TextEditingController();
  TextEditingController advanceFeatures = TextEditingController();
  TextEditingController singleChargeRange = TextEditingController();
  TextEditingController purpose = TextEditingController();
  TextEditingController description = TextEditingController();
  // List<File> selectedImage = [];
  Future<List<File>> pickMultipleImages() async{
    final result = await FilePicker.platform.pickFiles(type: FileType.image, allowMultiple: true);
    if(result != null){
        return result.paths.map((path) => File(path!)).toList();
    }
    return [];
  }



  bool isLoading = false;
  List<File> selectedImages = [];
  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<StoreCubit>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: SingleChildScrollView(
            child: BlocConsumer<StoreCubit, StoreState>(
              listener: (context, state) {
                if (state is AddCarLoading) {
                  isLoading = true;
                } else if (state is AddCarLoaded) {
                  isLoading = false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Car added successfully with images"),
                    ),
                  );
                  BlocProvider.of<SaleCubit>(context).fetchCarsSale();
                  BlocProvider.of<StoreCubit>(context).fetchCars();
                  Navigator.pop(context);
                } else if (state is AddCarFailure) {
                  isLoading = false;
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                return Column(
                  children: [
                    CustomAppBar(text: 'Add Car'),
                    Text(
                      "Enter info Your Car",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      controller: brand,
                      obSecureText: false,
                      text: 'Brand',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: model,
                      obSecureText: false,
                      text: 'model',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      obSecureText: false,
                      text: 'location',
                      controller: location,
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: price,
                      obSecureText: false,
                      text: 'price',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: year,
                      obSecureText: false,
                      text: 'year',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: carRegistrationNumber,
                      obSecureText: false,
                      text: 'car Registration Number',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: colors,
                      obSecureText: false,
                      text: 'Color',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: fuelType,
                      obSecureText: false,
                      text: 'fuel Type',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: capacity,
                      obSecureText: false,
                      text: 'capacity',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: engineOutput,
                      obSecureText: false,
                      text: 'enginOutPut',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: maxSpeed,
                      obSecureText: false,
                      text: 'Max Speed',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: advanceFeatures,
                      obSecureText: false,
                      text: 'Advance Features',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: singleChargeRange,
                      obSecureText: false,
                      text: 'single Charge Range',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: description,
                      obSecureText: false,
                      text: 'description',
                    ),
                    SizedBox(height: 10),
                    CustomTextField(
                      controller: purpose,
                      obSecureText: false,
                      text: 'purpose',
                    ),

                    SizedBox(height: 10),
                    GestureDetector(
                      onTap: () async {
                        final images = await pickMultipleImages();
                        setState(() {
                          selectedImages = images;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              color: Colors.black,
                            ),
                            SizedBox(width: 8),
                            Text('Add Images For Car'),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    if (selectedImages.isNotEmpty)
                      GridView.builder(
                        itemCount: selectedImages.length,
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemBuilder: (context, index) {
                          return Stack(
                            children: [
                              Image.file(
                                selectedImages[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedImages.removeAt(index);
                                    });
                                  },
                                  child: CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Colors.red[900],
                                    child: Icon(
                                      Icons.close,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                    SizedBox(height: 20),
                    CustomMaterialButton(
                      onPressed: () async {
                        // final images = await pickMultipleImages();
                        // selectedImages = images;

                        cubit.addCarForSale(
                          brand: brand.text,
                          model: model.text,
                          location: location.text,
                          price: int.parse(price.text),
                          year: int.parse(year.text),
                          carRegistrationNumber: carRegistrationNumber.text,
                          colors: colors.text
                              .split(',')
                              .map((e) => e.trim())
                              .toList(),
                          fuelType: fuelType.text,
                          capacity: int.parse(capacity.text),
                          engineOutput: int.parse(engineOutput.text),
                          maxSpeed: int.parse(maxSpeed.text),
                          advanceFeatures: advanceFeatures.text
                              .split(',')
                              .map((e) => e.trim())
                              .toList(),
                          singleChargeRange: int.parse(singleChargeRange.text),
                          images: selectedImages,
                          description: description.text,
                          token: '${await TokenManager.getToken()}',
                          purpose: purpose.text,
                        );
                      },
                      text: 'Add To Sale',
                      color: Colors.black,
                      colorText: Colors.white,
                      isLoading: isLoading,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
