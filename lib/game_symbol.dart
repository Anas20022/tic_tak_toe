import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

typedef VoidCallback = void Function()? ;
class GameSymbol extends StatelessWidget {
  String symbol ;
  VoidCallback onTap;
  GameSymbol({
    super.key,required this.symbol,required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child:symbol.isEmpty?SizedBox(): Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3.0),
          child: SvgPicture.asset("assets/icon/Vector_$symbol.svg"),
        )
      ),
    );
  }
}