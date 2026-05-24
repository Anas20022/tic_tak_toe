import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

typedef VoidCallback = void Function()? ;
class PlayerSymbol extends StatelessWidget {
  String symbol ;
  VoidCallback onTap;
   PlayerSymbol({
    super.key,required this.symbol,required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(39),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: SvgPicture.asset("assets/icon/Vector_$symbol.svg"),
        ),
      ),
    );
  }
}