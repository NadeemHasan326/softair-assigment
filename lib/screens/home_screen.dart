
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:softair_assignment/blocs/home_bloc.dart';
import 'package:softair_assignment/blocs/home_event.dart';
import 'package:softair_assignment/blocs/home_state.dart';
import 'package:softair_assignment/constants/color_constant.dart';
import 'package:softair_assignment/constants/font_constant.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeBloc _bloc = HomeBloc();

  @override
  void initState() {
    _bloc.add(InitEvent(context: context));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (context) => _bloc,
      child: Scaffold(
        backgroundColor: ColorConstant.whiteColor,
        body: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state is ShowConfirmationPopUpState) {
              _showConfirmationPop(state.index);
            }
          },
          builder: (context, state) {
            return _buildBody(width);
          },
        ),
      ),
    );
  }

  Future<void> _showConfirmationPop(int index) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: ColorConstant.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        insetPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Are you sure?",
              style: TextStyle(
                fontSize: 25,
                fontFamily: FontConstant.fustat,
                color: ColorConstant.blackColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Your medicine will be deleted permanantly",
              style: TextStyle(
                fontSize: 17,
                fontFamily: FontConstant.fustat,
                fontWeight: FontWeight.w500,
                color: ColorConstant.blackColor,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    _moveToBack();
                    _bloc.medicineList.removeAt(index);
                    setState(() {});
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 7, horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorConstant.keppel,
                    ),
                    child: Text(
                      "Yes",
                      style: TextStyle(
                        fontFamily: FontConstant.fustat,
                        fontSize: 16,
                        color: ColorConstant.whiteColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                InkWell(
                  onTap: _moveToBack,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 7, horizontal: 20),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: ColorConstant.keppel),
                    ),
                    child: Text(
                      "No",
                      style: TextStyle(
                        fontFamily: FontConstant.fustat,
                        fontSize: 16,
                        color: ColorConstant.keppel,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(double width) {
    return InkWell(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Column(
        children: [
          _buildTopHeader(width),
          SizedBox(height: 18),
          Expanded(
            child: Container(
              width: width,
              margin: EdgeInsets.only(left: 26, right: 23),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: ColorConstant.keppel),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.4,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Write name of medicine",
                            style: TextStyle(
                              fontFamily: FontConstant.fustat,
                              fontWeight: FontWeight.w600,
                              color: ColorConstant.keppel,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 10),
                          BlocBuilder<HomeBloc, HomeState>(
                            builder: (context, state) => (state is LoadingState)
                                ? Container(
                                  margin: EdgeInsets.only(left: width * 0.35,top: 90),
                                  child: CircularProgressIndicator(
                                      color: ColorConstant.keppel,
                                    ),
                                )
                                : Column(
                                    children: [
                                      ...List.generate(_bloc.medicineList.length, (
                                        index,
                                      ) {
                                        return Padding(
                                          padding: const EdgeInsets.only(bottom: 12),
                                          child: Row(
                                            children: [
                                              Text(
                                                "${index + 1}.",
                                                style: TextStyle(
                                                  fontFamily: FontConstant.fustat,
                                                  fontWeight: FontWeight.w400,
                                                  color: ColorConstant.blackColor,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                child: Text(
                                                  _bloc
                                                      .medicineList[index]
                                                      .medicineName,
                                                  style: TextStyle(
                                                    fontFamily: FontConstant.fustat,
                                                    fontWeight: FontWeight.w400,
                                                    color: ColorConstant.blackColor,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                height: 22,
                                                width: 42,
                                                decoration: BoxDecoration(
                                                  color: ColorConstant.keppel,
                                                  borderRadius: BorderRadius.circular(
                                                    2,
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.spaceAround,
                                                  children: [
                                                    InkWell(
                                                      onTap: () async {
                                                        _bloc.add(
                                                          DecreamentMedicineCounterEvent(
                                                            index,
                                                          ),
                                                        );
                                                      },
                                                      child: Icon(
                                                        Icons.remove,
                                                        size: 14,
                                                        color:
                                                            ColorConstant.whiteColor,
                                                      ),
                                                    ),
                                                    Text(
                                                      "${_bloc.medicineList[index].count}",
                                                      style: TextStyle(
                                                        fontFamily:
                                                            FontConstant.fustat,
                                                        fontSize: 12,
                                                        color:
                                                            ColorConstant.whiteColor,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        _bloc
                                                            .medicineList[index]
                                                            .count++;
                                                        setState(() {});
                                                      },
                                                      child: Icon(
                                                        Icons.add,
                                                        size: 14,
                                                        color:
                                                            ColorConstant.whiteColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  _buildBottomButtons(width),
                ],
              ),
            ),
          ),
          SizedBox(height: 27),
          _buildContinueButton(width),
        ],
      ),
    );
  }

  Widget _buildContinueButton(double width) {
    return Container(
      height: 40,
      width: width,
      alignment: Alignment.center,
      margin: EdgeInsets.only(left: 26, right: 23, bottom: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorConstant.keppel,
      ),
      child: Text(
        "Continue",
        style: TextStyle(
          fontFamily: FontConstant.fustat,
          fontWeight: FontWeight.w600,
          color: ColorConstant.whiteColor,
          fontSize: 20,
        ),
      ),
    );
  }

  Widget _buildBottomButtons(double width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            FocusScope.of(context).unfocus();
            _bloc.add(AddMedicineEvent(context));
          },
          child: Container(
            height: 40,
            width: width,
            alignment: Alignment.center,
            margin: EdgeInsets.only(left: 27, right: 27, bottom: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: ColorConstant.keppel,
            ),
            child: Text(
              "Add",
              style: TextStyle(
                fontFamily: FontConstant.fustat,
                fontWeight: FontWeight.w600,
                color: ColorConstant.whiteColor,
                fontSize: 20,
              ),
            ),
          ),
        ),
        Container(
          height: 40,
          width: width,
          alignment: Alignment.center,
          margin: EdgeInsets.only(left: 27, right: 27, bottom: 25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: ColorConstant.keppel),
          ),
          child: Text(
            "Confirm",
            style: TextStyle(
              fontFamily: FontConstant.fustat,
              fontWeight: FontWeight.w600,
              color: ColorConstant.keppel,
              fontSize: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopHeader(double width) {
    return Column(
      children: [
        Container(
          height: 132,
          width: width,
          decoration: BoxDecoration(
            color: ColorConstant.charcoalBlue,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 10, left: 16, right: 16),
            child: Row(
              children: [
                InkWell(
                  onTap: _moveToBack,
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 24,
                    color: ColorConstant.whiteColor,
                  ),
                ),
                SizedBox(width: 2),
                Expanded(
                  child: TextField(
                    controller: _bloc.controller,
                    style: TextStyle(
                      fontFamily: FontConstant.fustat,
                      fontWeight: FontWeight.w500,
                      color: ColorConstant.whiteColor,
                      fontSize: 18,
                    ),
                    decoration: InputDecoration(
                      hintText: "Enter your medicine name",
                      hintStyle: TextStyle(
                        fontFamily: FontConstant.fustat,
                        fontWeight: FontWeight.w500,
                        color: ColorConstant.whiteColor,
                        fontSize: 18,
                      ),
                      border: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                Icon(
                  Icons.shopping_cart,
                  size: 22,
                  color: ColorConstant.whiteColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  _moveToBack() {
    Navigator.of(context).pop();
  }
}
